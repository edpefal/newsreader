## Purpose
Da un camino repetible y manual para compilar, firmar, versionar y subir a Google Play un build de Android de producción, sin pasos manuales de firma ni de numeración, equivalente al de iOS y macOS.

## ADDED Requirements

### Requirement: Disparo manual del build de Android
El sistema SHALL requerir una acción manual explícita para compilar y distribuir un build de Android, y SHALL NOT dispararlo automáticamente en cada push o merge a `main`. El disparo SHALL poder hacerse desde la pestaña Actions de GitHub con el mismo mecanismo que los builds de iOS y macOS.

#### Scenario: Push a main sin acción manual
- **WHEN** se pushea o mergea un commit a `main`
- **THEN** no se dispara ningún build de Android

#### Scenario: Disparo manual del build de Android
- **WHEN** un colaborador dispara el workflow `android-play` desde GitHub o desde Codemagic
- **THEN** el sistema compila la app de Android a partir de la rama indicada, con `main` por defecto

### Requirement: Build de producción de Android firmado con la upload key
El sistema SHALL compilar un Android App Bundle en modo release con `--dart-define=APP_ENV=prod`, con la misma versión de Flutter que fija el CI, y SHALL firmarlo con la upload key del proyecto. Un build sin esa clave SHALL fallar en el workflow en vez de caer silenciosamente a la firma de debug.

#### Scenario: Build manual iniciado
- **WHEN** se inicia el build de Android
- **THEN** el bundle resultante usa `APP_ENV=prod` y está firmado con la upload key

#### Scenario: Falta la upload key
- **WHEN** el workflow corre sin la upload key disponible
- **THEN** el build termina en fallo con un mensaje que lo indica y no produce un bundle subible

### Requirement: Secretos de firma fuera del repositorio y respaldados
El sistema SHALL mantener la upload keystore y sus contraseñas fuera del repositorio, en el almacén de secretos de Codemagic, y el proyecto SHALL conservar un respaldo de la keystore y de sus contraseñas fuera de la máquina de desarrollo, de modo que perder un equipo no impida publicar actualizaciones.

#### Scenario: Revisión del repositorio
- **WHEN** se revisa el historial y el árbol del repositorio
- **THEN** no contienen ningún `.jks`, `.keystore`, `key.properties` ni contraseñas de firma

### Requirement: versionCode incremental calculado desde Google Play
El sistema SHALL asignar a cada build de Android un `versionCode` mayor que el último subido a Google Play, calculándolo en el workflow, de modo que un build nuevo nunca sea rechazado por reutilizar uno. El nombre de versión SHALL salir del `pubspec.yaml`, igual que en iOS.

#### Scenario: Build tras una subida previa
- **WHEN** el último build en Google Play tiene `versionCode` N
- **THEN** el siguiente build se compila con `versionCode` N+1

#### Scenario: Primera subida de la app
- **WHEN** Google Play todavía no tiene ningún build de la app
- **THEN** el build usa el `versionCode` inicial definido para el proyecto, mayor que cero

### Requirement: Distribución a una pista de pruebas de Google Play
El sistema SHALL subir el bundle a una pista de pruebas de Google Play (pruebas internas) con la integración de Codemagic, y SHALL NOT publicarlo directamente en producción. Pasar de pruebas a producción SHALL ser una acción manual en Play Console.

#### Scenario: Build exitoso
- **WHEN** el workflow termina bien
- **THEN** el bundle queda disponible para los testers de la pista de pruebas internas

#### Scenario: Publicación a producción
- **WHEN** el workflow termina bien
- **THEN** el build no se publica en producción hasta que alguien lo promueva a mano en Play Console
