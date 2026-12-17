## Context

Ver `proposal.md`. Estado al 2026-12-17: `flutter build appbundle --release` genera un AAB de 79 MB firmado con la upload key local (`android/app/upload-keystore.jks` + `android/key.properties`, ambos fuera de git y solo en la Mac del dueño; CN=Reevo, SHA-1 `83:A6:23:E1:4B:77:36:0C:C0:88:47:CF:2B:EF:18:77:B2:80:0E:5A`). `applicationId` `com.artlab.reevo`, `minSdk` 26, `targetSdk` 36. El `versionCode` sale del `+N` del `pubspec` (hoy 13) y `codemagic.yaml` solo tiene `ios-testflight` y `macos-testflight`.

En el código, Android hoy es "sin compras": `AppConfig.revenueCatApiKey` devuelve `null` salvo iOS/macOS, así que `RevenueCatSubscriptionStatusProvider` no configura el SDK. El manifiesto final ya incluye `INTERNET` y `BILLING` por los plugins. El login muestra "Continuar con Apple" en todas las plataformas, y `SignInWithApple.getAppleIDCredential` en Android exige un flujo web (Services ID y redirect) que el proyecto no tiene. Los textos del paywall (`paywallLegal*`), el aviso de borrado (`accountDeleteSubscriptionNotice`) y la URL de gestión (`manageSubscriptionsUrl`) están escritos para Apple.

En el servidor, `revenuecat-webhook` y `sync-entitlement` no interpretan el tipo de evento ni la tienda: consultan a RevenueCat si el entitlement `pro` del `app_user_id` está activo y hacen upsert en `entitlements`.

## Goals / Non-Goals

**Goals:**
- Publicar Reevo en Google Play con suscripciones mensual y anual que comparten el entitlement `pro` con iOS y macOS.
- Que el build a Play sea repetible y manual, como los de Apple, con `versionCode` calculado y firma sin pasos manuales.
- Que lo declarado en Play (datos, borrado de cuenta, planes) coincida con lo que la app hace.

**Non-Goals:**
- Sign in with Apple en Android (flujo web con Services ID).
- Notificaciones push, widgets o layouts específicos de Android: el layout adaptativo actual ya cubre teléfonos y tabletas.
- Cambiar precios, planes o límites del plan gratuito: Android replica los de iOS.
- Subir el Kotlin de Flutter (el aviso de 2.3.20) ni migrar a `material_ui`: son backlog aparte.
- Compras de un solo pago, ofertas promocionales o cualquier producto distinto del mensual y anual.

## Decisions

### D1. Android usa el mismo proyecto de RevenueCat, las mismas packages y el mismo entitlement
Se agrega una app "Reevo (Android)" de tipo Play Store al proyecto único existente. Los productos de Google Play (mensual y anual) se adjuntan a las packages `$rc_monthly` y `$rc_annual` del offering `default` y al entitlement `pro`. La llave pública `goog_…` entra en `AppConfig.revenueCatApiKey` para `TargetPlatform.android`; no es un secreto, igual que la de Apple. Con eso, `RevenueCatSubscriptionStatusProvider` configura el SDK en Android sin cambios de lógica.
*Alternativa descartada:* un proyecto de RevenueCat separado para Android; partiría el entitlement y rompería "comprar en una plataforma desbloquea las demás".

### D2. El servidor no cambia
`revenuecat-webhook` y `sync-entitlement` consultan el entitlement por la API REST con el `user_id` de Supabase, así que una compra de Google Play ya cae en `entitlements`. No hay migración ni orden de despliegue que cuidar. Se verifica con una compra de prueba y se revisa que `delete-account` también borre al cliente de RevenueCat para compras de Android.
*Alternativa descartada:* interpretar eventos de Google en el webhook; duplicaría lógica que RevenueCat ya resuelve.

### D3. Productos de Play: una suscripción con dos planes base
En Play Console, una suscripción `Reevo Premium` con un plan base mensual y otro anual (renovación automática), con los mismos precios que en la App Store y una oferta de prueba gratis de 7 días en el anual. Los identificadores se definen al crearlos y se registran en RevenueCat. Los precios por país los toma Google Play de la conversión; no se replica la tabla de Apple a mano.

### D4. Notificaciones de servidor de Google Play (RTDN) vía RevenueCat
Se activan las notificaciones en tiempo real de Play hacia el tema de Pub/Sub que indica RevenueCat, y se carga en RevenueCat el JSON de una cuenta de servicio con los permisos que pide su guía. RevenueCat avisa entonces al webhook existente. Si fallan o se retrasan, la sincronización inmediata tras comprar o restaurar (`sync-entitlement`) cubre la compra; solo renovaciones y expiraciones dependen de RTDN.

### D5. Login: ocultar Apple en Android, en la vista y no en el cubit
`login_options_view.dart` decide qué botones mostrar según `AppConfig.platformName` (no `dart:io`). `LoginCubit` y `AuthClient` no cambian. Los textos que dicen "Google o Apple" (`errorTooManyAuthRequests`, `loginEmailLinkedAccountsHint`) pasan a una variante por plataforma. Esto aplica la regla del proyecto: condiciones por plataforma con `AppConfig.platformName`.
*Alternativa descartada:* implementar el flujo web de Apple; exige Services ID, dominio de retorno y una Edge Function de callback para un botón que casi nadie usará en Android, y Google no lo exige.

### D6. Google Sign-In: cliente OAuth de Android con dos huellas
Se crea en Google Cloud un cliente OAuth de tipo Android con paquete `com.artlab.reevo`, primero con el SHA-1 de la upload key (sirve para builds locales y de Codemagic) y, cuando exista la app en Play, con el SHA-1 de la clave de Play App Signing (la que firma lo que instalan los usuarios). `serverClientId` no cambia. La falta de la segunda huella se manifiesta como `DEVELOPER_ERROR` solo en instalaciones desde Play, por eso es una tarea explícita y se prueba desde la pista interna.

### D7. Workflow `android-play` en Codemagic
Mismo patrón que iOS y macOS: disparo manual, `flutter` fijo en la versión del CI, `--dart-define=APP_ENV=prod`. La firma usa la upload keystore subida a Codemagic como secreto (ver D8), no `key.properties`. El `versionCode` se calcula con `google-play get-latest-build-number` más 1 y se pasa con `--build-number`; el nombre de versión sale del `pubspec`. Se publica en la pista de pruebas internas con una cuenta de servicio de Play. `build.gradle.kts` deja de caer a la firma de debug en el release del CI: si no hay clave, el build falla.
*Alternativa descartada:* subir el AAB a mano desde Play Console en cada versión; es lo más simple para la primera, pero el `versionCode` a mano repite el error que Codemagic ya evita en Apple.

### D8. La upload keystore: respaldo y secreto de Codemagic
La keystore y sus contraseñas se respaldan fuera de la Mac (gestor de contraseñas o almacenamiento cifrado) y se suben a Codemagic. Con Play App Signing, perderla no implica perder la app (Google puede restablecer la upload key), pero sí un trámite de varios días.

### D9. Textos por plataforma con claves separadas
Los textos que cambian (`paywallLegalTrial/Monthly/Annual`, `accountDeleteSubscriptionNotice`) tienen una variante para Google Play con clave propia (por ejemplo, sufijo `Play`), en en, es (neutro con tuteo) y fr; la capa de presentación elige según `AppConfig.platformName`. La URL de gestión pasa a ser `AppConfig.manageSubscriptionsUrl` por plataforma (Android: `https://play.google.com/store/account/subscriptions`).
*Alternativa descartada:* un texto genérico "tu tienda" para todas las plataformas; Apple exige mencionar el ID de Apple en el aviso de renovación y Google pide su propio medio de cobro.

### D10. Lanzamiento escalonado
Pista interna (testers de licencia, compras de prueba y login desde Play) → pista cerrada si Play la exige para la cuenta → producción con despliegue gradual. Cada paso a producción es manual en Play Console.

## Risks / Trade-offs

- **[Login con Google falla en instalaciones desde Play]** si falta el SHA-1 de Play App Signing → se agrega en cuanto aparece la clave y se prueba en la pista interna antes de promover.
- **[Rechazo de la primera revisión de Play]** por Data safety incompleto, falta del enlace de borrado o declaración de noticias → los requirements de `google-play-listing` se revisan contra la ficha antes de enviar, y las capturas no muestran datos personales.
- **[Compra de Android no llega a `entitlements`]** por credenciales de Google o RTDN mal configuradas en RevenueCat → la prueba con tester de licencia verifica compra, restauración, renovación acelerada, cancelación y traspaso entre cuentas antes de producción.
- **[Una cuenta con suscripción en dos tiendas]** (iOS y Android a la vez) → el entitlement es el mismo y basta con una activa; no se cancela la otra, y el texto de borrado de cuenta ya avisa de cancelar la suscripción en la tienda.
- **[Tamaño del AAB, 79 MB]** → Play entrega APK por arquitectura; se revisa el tamaño de descarga real y no se optimiza antes de medirlo.
- **[Pérdida de la upload keystore]** → respaldo (D8) y Play App Signing.
- **[Textos legales de renovación]** distintos por tienda duplican claves en tres idiomas → se acepta; son pocas claves y el test de voseo en español cubre `app_es.arb`.

## Migration Plan

1. Preparar servicios externos (Play Console, Google Cloud, RevenueCat) y el respaldo de la keystore; sin código.
2. Implementar el código (login, llave de RevenueCat, textos por plataforma, build.gradle, workflow) y subir la primera build a la pista interna.
3. Probar con testers de licencia; completar la ficha y los formularios.
4. Promover a producción con despliegue gradual. Sin cambios de servidor, no hay migración de datos ni rollback de backend: el rollback es detener el despliegue gradual o despublicar la app de Play.

## Open Questions

- Si la cuenta de Play exige una prueba cerrada con testers antes de dar acceso a producción (Play Console lo muestra al crear la app). Solo cambia el calendario, no los specs ni las tareas.
- Precios exactos y regiones de Google Play: se calculan al crear las suscripciones, con la intención de igualar los de iOS.
