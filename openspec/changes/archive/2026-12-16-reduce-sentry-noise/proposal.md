## Why

La revisión de Sentry del 2026-12-07 y las pruebas de TestFlight del 2026-12-11 mostraron dos fuentes de ruido o fragilidad:

- El stream de sesión (`authStateChanges`) no tiene manejador de errores: un `AuthRetryableFetchException` por red caída (REEVO-PROD-T) escapa a la zona y llega como `fatal`, aunque la app se recupera sola.
- Las fuentes (IBM Plex Sans y Newsreader) se descargan en ejecución con `google_fonts`: sin red o con una descarga lenta el texto cae a la fuente del sistema y la descarga puede fallar.

## What Changes

- `authStateChanges` se escucha con `onError`: los fallos de red de la sesión se ignoran (el SDK reintenta) y los demás se reportan como error normal, no como `fatal`.
- Las fuentes se empaquetan como assets y se desactiva la descarga en ejecución (`allowRuntimeFetching = false`).

Queda fuera de este change filtrar los errores de red del sync (`CloudSyncException`): se siguen reportando como hoy.

## Capabilities

### New Capabilities

### Modified Capabilities
- `observability`: los fallos del stream de sesión no se reportan como fatales.

## Impact

- `lib/main.dart`, `lib/presentation/theme/app_theme.dart`, `pubspec.yaml` y los TTF bajo `google_fonts/`.
- La app crece unos cientos de KB por las fuentes.
