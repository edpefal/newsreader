## Context

El error está en el código de `sentry_flutter` 8.14.2 (`android/build.gradle` línea `languageVersion = "1.6"`), no en la configuración del proyecto. Kotlin 2.2 dejó de admitir el lenguaje 1.6. Revisando las versiones publicadas: la serie 8 termina en 8.14.2 y sigue con 1.6; la 9.2.0 también; la 9.3.0 en adelante ya no lo fija. La 10.x tampoco.

## Decisions

### D1. Subir a la serie 9, no a la 10 ni bajar Kotlin

- **Serie 9 (elegida):** es la menor subida que elimina el problema. Los cambios que rompen la 8→9 (mínimos de Dart 3.5 y Flutter 3.24, API de feedback antigua, `enableTracing`, clases mutables) no tocan lo que el app usa. Se toma la última 9.x que resuelva, no la 9.3.0, para no quedar en una versión de hace meses.
- **Serie 10:** otro salto mayor sin necesidad para este bug. Se evalúa aparte cuando haga falta.
- **Bajar Kotlin a 2.1.x:** contradice la plantilla de Flutter 3.47, que usa 2.2.20, y deja el problema para la próxima subida.

### D2. Qué se revisa por el cambio de SDK nativo

La subida arrastra sentry-android 8.x y una sentry-cocoa más nueva, que también usan iOS y macOS. Se vuelve a compilar iOS y macOS, y se confirma que el `Info.plist` y los entitlements no cambian. Se revisa que `sendDefaultPii = false` siga siendo suficiente: la revisión de Sentry del 2026-12-07 reportó que los eventos nativos de colgado en dev guardaban la IP pese a esa opción (dato sin verificar por separado), y la 9 cambia algunos valores por defecto.

## Risks / Trade-offs

- Una API que el análisis no detecte rompe en tiempo de ejecución. Mitigación: tests de `DefaultTelemetryClient` y una prueba manual de que llega un error de prueba a `reevo-dev`.
- `anrEnabled` por defecto añade eventos de "app colgada" en dev. Es ruido conocido; se decide si se apaga al verlo.
