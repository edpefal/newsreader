## 1. Subida del paquete

- [ ] 1.1 Rama `fix-android-build-sentry-kotlin` desde `add-macos-support-impl` (o desde `main` si ya se mergeó)
- [ ] 1.2 Subir `sentry_flutter` y `sentry` en `pubspec.yaml` a la última 9.x que resuelva y correr `flutter pub get`
- [ ] 1.3 Revisar la guía de migración 8→9 contra `default_telemetry_client.dart` y ajustar lo que haga falta

## 2. Verificación

- [ ] 2.1 `flutter analyze` y `flutter test` sin fallos
- [ ] 2.2 `flutter build apk --debug` compila (antes fallaba en `sentry_flutter`)
- [ ] 2.3 iOS (sin firma) y macOS (release, con `FLUTTER_XCODE_CODE_SIGNING_ALLOWED=NO`) compilan; macOS sigue universal (`lipo -archs`)
- [ ] 2.4 Confirmar que `sendDefaultPii = false` sigue evitando la IP en eventos nativos, o fijar la opción que corresponda

## 3. Cierre

- [ ] 3.1 Marcar la tarea 3.2 de `upgrade-flutter-to-3-47` con el resultado
- [ ] 3.2 El usuario prueba una build de TestFlight (iOS y Mac) y confirma que los errores siguen llegando a Sentry
- [ ] 3.3 Confirmar con el usuario que todo está verificado antes de archivar el change en el mismo PR final
