## Context

`authStateChanges` se escucha en `main.dart` sin `onError`; el error del refresco de token sube como excepción de zona y Sentry lo marca `fatal`. Las fuentes salen de `GoogleFonts.ibmPlexSansTextTheme()` y `GoogleFonts.newsreaderTextTheme()` en `app_theme.dart`, que las descarga y cachea en ejecución.

## Decisions

### D1. Errores de red del stream de sesión
Se ignoran los que son `AuthRetryableFetchException`, `SocketException` o `ClientException`. El resto se reporta con nivel `error` mediante `TelemetryClient.captureException`. No se toca `SupabaseAuthClient`, porque el stream lo consume `main.dart`. El manejador se extrae a una función testeable, como ya se hizo con `handleAuthStateChange`.

### D2. Fuentes como assets
`google_fonts` ya soporta fuentes empaquetadas: se agregan los TTF (solo los pesos y estilos que usa el tema) bajo `google_fonts/` en `pubspec.yaml` y se fija `GoogleFonts.config.allowRuntimeFetching = false` en `main`. Alternativa descartada: declararlas como fuentes de Flutter y quitar `google_fonts`; obliga a reescribir `app_theme.dart` y la regla de abstracciones.

## Risks / Trade-offs

- Si falta un peso de fuente en los assets, con `allowRuntimeFetching = false` el texto cae a la fuente del sistema en vez de descargarla. Mitigación: un test que construye el tema y revisa los pesos que usa la app.
