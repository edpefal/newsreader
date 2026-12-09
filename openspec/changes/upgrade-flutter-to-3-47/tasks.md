## 1. Decisión

- [x] 1.1 Decidido por el usuario el 2026-12-06: se sube el mínimo a iOS 15 sin medir en PostHog (D2)

## 2. Toolchain

- [x] 2.1 Crear la rama desde `add-macos-support-impl` (D4) y subir el Flutter local a 3.47.9
- [x] 2.2 `flutter pub get`, `flutter analyze` y `flutter test`; corregir lo que falle sin silenciar lints
- [x] 2.3 Subir `platform :ios` e `IPHONEOS_DEPLOYMENT_TARGET` a 15.0 y regenerar pods de iOS y macOS

## 3. Compilación local

- [x] 3.1 Build de release de macOS (con `FLUTTER_XCODE_CODE_SIGNING_ALLOWED=NO`) y confirmar con `lipo -archs` que muestra `x86_64` y `arm64`
- [x] 3.2 Build de iOS sin firma y build de Android (2026-12-09: iOS y apk debug compilan con `sentry_flutter` 9.30.2, ver `fix-android-build-sentry-kotlin`)
  - 2026-12-06: iOS compila. Android falla en `sentry_flutter` 8.14.2 ("Language version 1.6 is no longer supported" con Kotlin 2.2.20); falla igual con 3.44.6, así que es anterior a este change. El usuario decidió resolverlo en el change `fix-android-build-sentry-kotlin` (2026-12-08); esta tarea se cierra allí.

## 4. CI/CD

- [x] 4.1 Pin de `ci.yml` a 3.47.9 y actualizar su comentario
- [x] 4.2 `flutter: 3.47.9` en `ios-testflight` y `macos-testflight` de `codemagic.yaml`
- [x] 4.3 Con confirmación del usuario, push, PR y disparo de `macos-testflight` e `ios-testflight`
  - 2026-12-07: PR #87 abierto contra `add-macos-support-impl`; builds de Codemagic `6b16f0fbd3c81bc9c0595b32` (macOS) y `6b16f1069b7eac23495b6431` (iOS).

## 5. Verificación y cierre

- [x] 5.1 El usuario recorre las builds de TestFlight en iPhone, iPad y Mac
  - Estado 2026-12-08: hecho. El usuario probó la 1.12.0 en Mac (build 1), iPhone y iPad (build 27) sin problemas.
- [x] 5.2 Actualizar `CLAUDE.md` y `README.md` si citan versiones o mínimos
- [x] 5.3 Marcar 7.3 y 7.4 de `add-macos-support` según el resultado
