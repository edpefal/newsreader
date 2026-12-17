## ADDED Requirements

### Requirement: Instrucciones públicas para solicitar el borrado de la cuenta
El sitio público SHALL ofrecer una página con una URL estable que explique cómo borrar la cuenta de Reevo y sus datos: desde Ajustes dentro de la app y, para quien ya no tiene la app instalada, mediante una solicitud por correo de soporte. La página SHALL indicar qué datos se borran, cuáles se conservan (si alguno) y en qué plazo, y SHALL aclarar que borrar la cuenta no cancela la suscripción de Apple ni la de Google Play.

#### Scenario: Visitante sin la app quiere borrar su cuenta
- **WHEN** una persona abre la URL de borrado de cuenta sin tener la app instalada
- **THEN** ve cómo solicitar el borrado por correo, qué datos se eliminan y en cuánto tiempo

#### Scenario: URL apta para la ficha de Google Play
- **WHEN** se revisa la URL de borrado de cuenta declarada en la ficha de Google Play
- **THEN** es pública, no requiere iniciar sesión y mantiene la misma dirección entre versiones del sitio
