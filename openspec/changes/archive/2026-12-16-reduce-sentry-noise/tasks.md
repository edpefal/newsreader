## 1. Stream de sesión

- [x] 1.1 En `main.dart`, escuchar `authStateChanges` con `onError`: ignorar fallos de red y reportar el resto con nivel `error`
- [x] 1.2 Test del manejador de errores del stream (red ignorada, otro error reportado)

## 2. Fuentes empaquetadas

- [x] 2.1 Agregar los TTF de IBM Plex Sans y Newsreader que usa el tema bajo `google_fonts/` y declararlos en `pubspec.yaml`
- [x] 2.2 Fijar `GoogleFonts.config.allowRuntimeFetching = false` en `main`
- [x] 2.3 Test de que el tema se construye sin red con los pesos usados

## 3. Verificación

- [x] 3.1 `flutter analyze` y `flutter test` sin fallos
- [x] 3.2 El usuario prueba una build de TestFlight sin conexión: el texto conserva las fuentes y la app no registra un error fatal por el refresco de sesión
- [x] 3.3 Confirmar con el usuario que todo está verificado antes de archivar el change en el mismo PR final
