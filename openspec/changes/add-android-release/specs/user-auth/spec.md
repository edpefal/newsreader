## ADDED Requirements

### Requirement: Opciones de inicio de sesión según la plataforma
El sistema SHALL ofrecer en la pantalla de login solo los métodos que funcionan en la plataforma. En Android SHALL NOT mostrar "Continuar con Apple"; ofrece Google y, cuando esté habilitado, el correo con código. En iOS y macOS se ofrecen Google y Apple como hasta ahora. Los textos de ayuda y de error que sugieren otro método SHALL nombrar solo los disponibles en la plataforma.

#### Scenario: Login en Android
- **WHEN** un usuario abre la pantalla de login en Android
- **THEN** ve "Continuar con Google" (y el acceso por correo si está habilitado) y no ve "Continuar con Apple"

#### Scenario: Límite de envíos de códigos en Android
- **WHEN** el envío del código de acceso por correo se rechaza por exceso de solicitudes en Android
- **THEN** el mensaje sugiere iniciar sesión con Google, sin mencionar Apple

#### Scenario: Login en iOS y macOS sin cambios
- **WHEN** un usuario abre la pantalla de login en iOS o macOS
- **THEN** sigue viendo "Continuar con Google" y "Continuar con Apple"

### Requirement: Inicio de sesión con Google en el build de Google Play
El sistema SHALL permitir iniciar sesión con Google en el build de producción distribuido por Google Play, sea cual sea la clave con la que Google firme la app (upload key en pruebas locales o de Codemagic, clave de Play App Signing en la tienda).

#### Scenario: Login con Google en una instalación desde Play
- **WHEN** un usuario instala Reevo desde Google Play y toca "Continuar con Google"
- **THEN** completa el flujo nativo y se crea la sesión, sin error de configuración de la app

#### Scenario: Login con Google en un build firmado con la upload key
- **WHEN** se instala un build de producción firmado con la upload key y el usuario toca "Continuar con Google"
- **THEN** el login se completa igual que en una instalación desde Play
