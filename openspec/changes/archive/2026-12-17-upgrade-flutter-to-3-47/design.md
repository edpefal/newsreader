## Context

Ver `proposal.md`. Verificado el 2026-12-06 en los tags del SDK de Flutter:

| Versión | `-verify_arch` por arquitectura | `material.dart` deprecado | Mínimo iOS / macOS |
|---|---|---|---|
| 3.44.6 (actual) | no | no | 13.0 / 10.15 |
| 3.44.8 y 3.44.9 | sí | no | 13.0 / 10.15 |
| 3.47.9 | sí | no | 15.0 / 12.0 |
| 3.50.2 (`stable`) | sí | sí | 15.0 / 12.0 |

El fallo se reprodujo en local con Xcode 27.2 y 3.44.6. Que 3.47.9 lo resuelva está verificado leyendo el código, no compilando.

## Goals / Non-Goals

**Goals:**
- Build universal de macOS correcto con Xcode 27, en local y en Codemagic.
- La misma versión de Flutter, fijada, en local, CI y los dos workflows de Codemagic.

**Non-Goals:**
- Migrar a `material_ui` / `cupertino_ui`.
- Actualizar dependencias que no sean necesarias para compilar.
- Migrar de CocoaPods a Swift Package Manager.

## Decisions

### D1. 3.47.9, no 3.44.9 ni 3.50.2
3.44.9 corrige `lipo` con menos riesgo, y fue la recomendación inicial; el usuario eligió 3.47 el 2026-12-06. 3.50.2 obliga a migrar los imports de Material, que es otro change.

### D2. Mínimo de iOS 15
Lo exigen Flutter 3.47 y Xcode 27. El usuario lo aceptó el 2026-12-06 sin medir antes en PostHog cuántos usuarios siguen en iOS 14.

### D3. Mantener `xcode: latest`
Con Flutter corregido y los mínimos al día no hace falta fijar Xcode. Si la corrida falla por Xcode, se evalúa fijarlo.

### D4. Rama apilada sobre `add-macos-support-impl`
`macos/` y el workflow `macos-testflight` solo existen en esa rama (PR #86, sin mergear a la espera de pruebas). Se implementa en una rama creada desde ella, con PR contra ella, para que #86 llegue a `main` con un build que funciona.

## Risks / Trade-offs

- [Un plugin no compila con 3.47.9] → compilar iOS, macOS y Android antes de tocar CI; subir solo el paquete que falle.
- [`sign_in_with_apple` 6.1.4 no soporta Swift Package Manager] → hoy es solo un aviso; comprobar que con 3.47.9 siga siéndolo.
- [Deprecaciones nuevas rompen `flutter analyze`] → corregirlas, no silenciarlas.
- [Regresiones visuales] → recorrido manual del usuario en iPhone, iPad y Mac.

*Rollback:* revertir el PR y volver a Flutter 3.44.6; no hay datos ni servidor involucrados.
