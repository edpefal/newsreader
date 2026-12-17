## Why

Reevo ya compila en Android (el PR #88 arregló Kotlin), pero no se puede publicar en Google Play: Android no tiene compras, el login de Apple se ofrece donde no funciona, no hay build firmado ni versionado para Play, y faltan los requisitos de la ficha (privacidad, borrado de cuenta, acceso del revisor). El usuario ya tiene una cuenta de Google Play con apps de suscripción, así que Android sale **con compras desde el primer lanzamiento**, compartiendo el entitlement `pro` con iOS y macOS.

## What Changes

- **Compras en Android** con RevenueCat: se habilita el SDK en Android con su propia llave pública, el paywall propio ofrece los planes mensual y anual de Google Play (anual con 7 días de prueba, como en iOS) y se puede restaurar. Los productos se agregan a las mismas packages y al mismo entitlement `pro` del proyecto único de RevenueCat. **BREAKING (spec):** se elimina el requirement "Sin compras en Android".
- **Suscripciones compartidas entre plataformas**: una compra en Google Play desbloquea las funciones en cualquier otra plataforma con la misma cuenta, y viceversa. El servidor no cambia: `revenuecat-webhook` y `sync-entitlement` consultan el entitlement por la API REST de RevenueCat, sin importar la tienda. Las notificaciones de servidor de Google Play (RTDN) llegan a RevenueCat.
- **Login en Android**: se oculta "Continuar con Apple" (no funciona sin un flujo web que no se implementa), Google Sign-In queda configurado para el build de Play (cliente OAuth de Android con el SHA-1 de la upload key y el de Play App Signing) y los textos que sugieren "Google o Apple" se adaptan.
- **Textos por plataforma**: el aviso legal del paywall, el aviso al borrar la cuenta y el enlace para gestionar la suscripción dicen Google Play en Android (en, es y fr).
- **Build y publicación**: nuevo workflow de Codemagic `android-play` de disparo manual, que compila el AAB firmado con la upload key, calcula el `versionCode` siguiente a partir de Play y lo sube a una pista de pruebas. `codemagic-trigger.yml` acepta `android-play`. Respaldo de la upload keystore.
- **Requisitos de la ficha de Play**: política de privacidad y términos, formulario Data safety coherente con lo que la app recolecta, clasificación de contenido, declaración de app de noticias, URL web para solicitar el borrado de la cuenta (la página vive en `reevo-web`), cuenta de prueba para el revisor, y textos y capturas en en/es/fr.
- **Pruebas**: testers de licencia de Play y compras de prueba de punta a punta (compra, restauración, renovación acelerada, cancelación, traspaso entre cuentas).

## Capabilities

### New Capabilities
- `android-play-deploy`: compilar, firmar, versionar y subir a Google Play un build de Android de producción de forma manual y repetible.
- `google-play-listing`: requisitos de cumplimiento y de contenido de la ficha de Google Play (privacidad, Data safety, borrado de cuenta, acceso del revisor, localización).

### Modified Capabilities
- `subscription-paywall`: Android pasa de "sin compras" a ofrecer las mismas compras que iOS y macOS, con textos legales y de gestión propios de Google Play.
- `subscription-entitlements`: las compras de Google Play comparten el entitlement `pro` y llegan al servidor por el mismo camino.
- `user-auth`: en Android no se ofrece el login con Apple y los avisos no lo mencionan; el login con Google funciona en el build de Play.
- `codemagic-manual-trigger`: el disparo manual acepta el workflow `android-play`.
- `web-support-page`: el sitio explica cómo solicitar el borrado de la cuenta, con una URL estable apta para Google Play.

## Impact

- **Código:** `AppConfig` (llave de RevenueCat y URL de gestión por plataforma), `login_options_view.dart`/`LoginCubit`, `l10n/*.arb` (en, es, fr), `settings_screen.dart` y `DeleteAccountDialog`, paywall, `android/app/build.gradle.kts` (versionCode desde el build, firma), `codemagic.yaml`, `.github/workflows/codemagic-trigger.yml`.
- **Servicios externos (a cargo del usuario):** Google Play Console (app, suscripciones, RTDN, Data safety, ficha), Google Cloud (cliente OAuth de Android, cuenta de servicio), RevenueCat (app de Android, credenciales de Google, productos, llave `goog_…`), Codemagic (keystore y cuenta de servicio de Play).
- **Otro repositorio:** la página de borrado de cuenta se agrega en `reevo-web` con su propio change.
- **Servidor:** sin cambios de código previstos; se verifica que `revenuecat-webhook`, `sync-entitlement` y `delete-account` funcionen con una compra de Android.
- **Sin cambios de esquema** ni de Edge Functions; no aplica el orden de despliegue de servidor y clientes.
