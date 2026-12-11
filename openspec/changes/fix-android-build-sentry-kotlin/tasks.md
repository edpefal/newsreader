## 1. Subida del paquete

- [x] 1.1 Rama `fix-android-build-sentry-kotlin` desde `add-macos-support-impl` (o desde `main` si ya se mergeó)
- [x] 1.2 Subir `sentry_flutter` y `sentry` en `pubspec.yaml` a la última 9.x que resuelva (9.30.2; arrastra Sentry/HybridSDK 8.58.4, hubo que correr `pod update Sentry/HybridSDK` en ios y macos) y correr `flutter pub get`
- [x] 1.3 Revisar la guía de migración 8→9 contra `default_telemetry_client.dart` y ajustar lo que haga falta (sin cambios de código: `flutter analyze` limpio)

## 2. Verificación

- [x] 2.1 `flutter analyze` y `flutter test` sin fallos
- [x] 2.2 `flutter build apk --debug` compila (antes fallaba en `sentry_flutter`)
- [x] 2.3 iOS (sin firma) y macOS (release, con `FLUTTER_XCODE_CODE_SIGNING_ALLOWED=NO`) compilan; macOS sigue universal (`lipo -archs`)
- [x] 2.4 Confirmar que `sendDefaultPii = false` sigue evitando la IP en eventos nativos, o fijar la opción que corresponda (se mantiene fijada explícitamente en `false`; el efecto sobre eventos nativos se confirma con la prueba de TestFlight, 3.2)

## 3. Cierre

- [x] 3.1 Marcar la tarea 3.2 de `upgrade-flutter-to-3-47` con el resultado
- [x] 3.2 El usuario prueba una build de TestFlight (iOS y Mac) y confirma que los errores siguen llegando a Sentry (2026-12-11: Mac 1.12.0+3 e iOS 1.12.1+28 abren y cargan el Inbox; `CloudSyncException` y un "App Hanging" nativo llegan a reevo-prod con `ipAddress` nulo, a diferencia de la build 2 con Sentry 8)
- [ ] 3.3 Confirmar con el usuario que todo está verificado antes de archivar el change en el mismo PR final
