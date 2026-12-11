## Why

La app no compila para Android: `sentry_flutter` 8.14.2 fija `kotlinOptions.languageVersion = "1.6"` en su `android/build.gradle`, y Kotlin 2.2.20 (el que usa la plantilla de Flutter 3.47) ya no admite esa versión del lenguaje ("Language version 1.6 is no longer supported"). Se verificó el 2026-12-06 que falla igual con Flutter 3.44.6, así que es anterior a `upgrade-flutter-to-3-47` y bloquea su tarea 3.2.

Android no se distribuye hoy (no hay compras y no hay workflow de Android), pero un build roto esconde otros problemas de esa plataforma y se descubre justo cuando alguien lo necesita.

## What Changes

- Subir `sentry_flutter` y `sentry` de `^8.14.2` a `^9.3.0` o posterior dentro de la serie 9. Se comprobó en el código publicado que la 9.2.0 todavía fija Kotlin 1.6 y la 9.3.0 ya no. Se elegirá la última 9.x que resuelva.
- Adaptar `DefaultTelemetryClient` solo si el análisis o los tests lo exigen. Usa `SentryFlutter.init`, `sendDefaultPii`, `captureException`, `captureMessage`, `addBreadcrumb`, `configureScope` y `SentryUser`, que el changelog de la 9.0.0 no marca como removidos.
- Confirmar que `flutter build apk` compila y cerrar la tarea 3.2 de `upgrade-flutter-to-3-47`.
- **BREAKING (comportamiento):** la serie 9 activa `anrEnabled` por defecto y el enmascarado de capturas de pantalla. Se deja explícito en las opciones lo que importe para la privacidad (`sendDefaultPii = false` ya está).
- Fuera de alcance: la serie 10, el arreglo de los issues de Sentry y cualquier cambio de compras o de distribución de Android.

## Capabilities

### New Capabilities

### Modified Capabilities

## Impact

- **Dependencias:** `pubspec.yaml`, `pubspec.lock`. El SDK nativo sube con el paquete: sentry-android 8.x (hoy 7.22.4) y sentry-cocoa en iOS y macOS (hoy 8.46.0).
- **Código:** `lib/core/observability/default_telemetry_client.dart` y su test, si hace falta.
- **Plataformas:** hay que volver a compilar iOS y macOS, porque cambia el SDK nativo. Android pasa de no compilar a compilar.
- **Usuarios y backend:** ninguno.
