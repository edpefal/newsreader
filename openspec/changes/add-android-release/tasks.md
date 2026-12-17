## 1. Servicios externos previos (a cargo del usuario, sin código)

- [ ] 1.1 Respaldar la upload keystore (`android/app/upload-keystore.jks`) y sus contraseñas fuera de la Mac, y anotar dónde quedaron
- [ ] 1.2 Crear la app "Reevo" en Google Play Console (paquete `com.artlab.reevo`), activar Play App Signing y anotar si Play pide prueba cerrada para esta cuenta
- [ ] 1.3 En Google Cloud, crear el cliente OAuth de tipo Android (paquete `com.artlab.reevo`) con el SHA-1 de la upload key `83:A6:23:E1:4B:77:36:0C:C0:88:47:CF:2B:EF:18:77:B2:80:0E:5A`
- [ ] 1.4 Crear en Play Console la suscripción Reevo Premium con plan base mensual y anual (prueba gratis de 7 días en el anual), con los precios de iOS
- [ ] 1.5 Crear la app "Reevo (Android)" en RevenueCat, cargar el JSON de la cuenta de servicio de Google, adjuntar los productos de Play a `$rc_monthly`, `$rc_annual` y al entitlement `pro`, y copiar la llave pública `goog_…`
- [ ] 1.6 Activar las notificaciones en tiempo real de Play hacia el tema de Pub/Sub que indica RevenueCat y comprobar en RevenueCat que la integración queda en verde
- [ ] 1.7 Crear una cuenta de servicio de Play para Codemagic (publicar en pistas) y subir la upload keystore a Codemagic como secreto

## 2. Login en Android

- [x] 2.1 Ocultar "Continuar con Apple" en Android en `login_options_view.dart`, según `AppConfig.platformName`, dejando iOS y macOS sin cambios
- [x] 2.2 Crear variantes por plataforma de `errorTooManyAuthRequests` y `loginEmailLinkedAccountsHint` que no mencionen Apple en Android, en `app_en.arb`, `app_es.arb` (neutro, tuteo) y `app_fr.arb`, y correr `flutter gen-l10n`
- [x] 2.3 Tests de widget: Android no muestra el botón de Apple; iOS y macOS sí; los avisos usan la variante de cada plataforma
- [ ] 2.4 Verificar el login con Google en un build de producción firmado con la upload key instalado en un dispositivo Android

## 3. Compras en Android

- [ ] 3.1 En `AppConfig.revenueCatApiKey`, devolver la llave `goog_…` para `TargetPlatform.android` y actualizar los comentarios que dicen que Android no tiene compras
- [x] 3.2 Convertir `manageSubscriptionsUrl` en un valor por plataforma (Android: `https://play.google.com/store/account/subscriptions`) y usarlo en Ajustes y en `DeleteAccountDialog`
- [x] 3.3 Crear las variantes de Google Play de `paywallLegalTrial`, `paywallLegalMonthly`, `paywallLegalAnnual` y `accountDeleteSubscriptionNotice` en `app_en.arb`, `app_es.arb` y `app_fr.arb`, elegirlas por `AppConfig.platformName` y correr `flutter gen-l10n`; revisar a mano que el español no tenga voseo
- [ ] 3.4 Actualizar los tests existentes del proveedor de suscripciones y del paywall que asumen "sin compras" en Android, y agregar tests para la llave por plataforma, la URL de gestión y los textos de Play
- [x] 3.5 Revisar que el paywall (modal bajo 840dp, diálogo desde 840dp) y Ajustes se vean bien en teléfono y tableta Android, razonando sobre el ancho adaptativo
- [x] 3.6 Confirmar que `revenuecat-webhook`, `sync-entitlement` y `delete-account` funcionan con un cliente de Android: revisar el código y correr `(cd supabase/functions/<nombre> && deno test --allow-env)`

## 4. Build y publicación

- [x] 4.1 En `android/app/build.gradle.kts`, leer la firma de las variables de entorno de Codemagic además de `key.properties`, y hacer que el build release de CI falle si no hay clave en vez de usar la firma de debug
- [x] 4.2 Agregar a `codemagic.yaml` el workflow `android-play` (disparo manual, Flutter fijo, `APP_ENV=prod`, `versionCode` = último de Play + 1, AAB firmado, publicación en la pista de pruebas internas)
- [x] 4.3 En `.github/workflows/codemagic-trigger.yml`, agregar `android-play` al `choice` y a la validación previa a la llamada a la API de Codemagic
- [ ] 4.4 Disparar `android-play` desde `main` y comprobar que el bundle llega a la pista interna con el `versionCode` esperado

## 5. Ficha y cumplimiento de Google Play

- [ ] 5.1 Agregar en `reevo-web` (change propio) la página pública de borrado de cuenta con URL estable, y declarar esa URL en Play Console
- [ ] 5.2 Redactar título, descripción corta y completa en en/es/fr, fieles a los límites del plan gratuito y de Premium, sin prometer lo que Android no tenga
- [ ] 5.3 Preparar ícono de 512 px, gráfico destacado de 1024×500 y capturas de teléfono (y de tableta si aplica) sin datos personales
- [ ] 5.4 Completar Data safety de forma coherente con lo que se envía a Supabase, PostHog, Sentry y RevenueCat, y con la política de privacidad
- [ ] 5.5 Completar clasificación de contenido, audiencia objetivo, declaración de anuncios y declaración de app de noticias
- [ ] 5.6 Crear la cuenta de prueba y las notas de acceso para el revisor, y comprobar que entra al Inbox con el build revisado

## 6. Pruebas de compras con testers de licencia

- [ ] 6.1 Agregar la cuenta de prueba como tester de licencia en Play Console y comprobar el paywall con los precios de Play
- [ ] 6.2 Probar compra mensual y compra anual con prueba gratis: el entitlement se refleja en `entitlements` y se desbloquea en la app
- [ ] 6.3 Probar restaurar compras en Android, una suscripción de iOS reconocida en Android y una de Android reconocida en iOS con la misma cuenta
- [ ] 6.4 Probar renovación acelerada, cancelación y expiración: `entitlements` pasa a inactivo cuando RevenueCat lo notifica
- [ ] 6.5 Probar el borrado de cuenta con suscripción activa en Android (aviso y enlace de gestión)

## 7. Lanzamiento

- [ ] 7.1 Con la app en la pista interna, agregar el SHA-1 de la clave de Play App Signing al cliente OAuth de Android y verificar el login con Google en una instalación desde Play
- [ ] 7.2 Pasar a prueba cerrada solo si Play lo exige, y promover a producción con despliegue gradual tras el visto bueno del usuario
- [ ] 7.3 Actualizar `CLAUDE.md` y `README.md` (Android ahora con compras, nuevo workflow `android-play`, llave de RevenueCat por plataforma) y correr `flutter analyze` y `flutter test`
- [ ] 7.4 Confirmar con el usuario que todo está verificado antes de archivar el change en el mismo PR final
