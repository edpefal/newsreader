## Why

Flutter 3.44.6 no genera builds universales con Xcode 27: llama a `lipo -verify_arch arm64 x86_64` y Xcode 27 solo admite una arquitectura por llamada. Esto bloquea el primer build de macOS en TestFlight (`add-macos-support`, tarea 7.3). Se sube a 3.47.9, que ya lo corrige y todavía no deprecia `package:flutter/material.dart`.

## What Changes

- Subir Flutter de 3.44.6 a 3.47.9 en la máquina de desarrollo, en `ci.yml` y en `codemagic.yaml`.
- Fijar `flutter: 3.47.9` también en el workflow `ios-testflight`, que hoy usa `stable` (ahora 3.50.2, que sí deprecia `material.dart`).
- **BREAKING (usuarios con iOS 14):** Flutter 3.47 exige iOS 15; el proyecto está en 14.0. Xcode 27 exige el mismo mínimo. macOS ya cumple (12.0).
- Sin cambios de comportamiento ni de interfaz. La migración a `material_ui` queda fuera: sigue en `migrate-to-material-ui-packages`, para 3.50 o posterior.

## Capabilities

### New Capabilities

### Modified Capabilities

## Impact

- **Toolchain y CI/CD:** `.github/workflows/ci.yml`, `codemagic.yaml` (ambos workflows), Flutter local.
- **iOS:** `ios/Podfile` y `IPHONEOS_DEPLOYMENT_TARGET` en `ios/Runner.xcodeproj/project.pbxproj`.
- **Dependencias:** `pubspec.lock`, `Podfile.lock`; solo se suben los paquetes que 3.47.9 obligue.
- **Android:** Gradle 8.14, AGP 8.11.1 y Kotlin 2.2.20 ya cumplen los mínimos que valida 3.47.9.
- **Usuarios:** quienes estén en iOS 14 dejan de recibir actualizaciones.
- **Backend:** ninguno.
