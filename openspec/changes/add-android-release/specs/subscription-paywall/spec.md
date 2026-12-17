## ADDED Requirements

### Requirement: Compras en Android
El sistema SHALL ofrecer en Android las mismas compras que en iOS y macOS: el paywall presenta los planes mensual y anual con los precios que devuelve Google Play, permite comprarlos y restaurar compras, y enlaza a la gestión de suscripciones de Google Play. El plan anual SHALL incluir la misma prueba gratis de 7 días que en iOS. Las compras hechas en Android, iOS y macOS SHALL compartir el mismo entitlement `pro`.

#### Scenario: Paywall en Android
- **WHEN** un usuario sin suscripción abre el paywall en Android
- **THEN** ve los planes mensual y anual con los precios de Google Play y un botón para comprar el plan seleccionado

#### Scenario: Compra en Android
- **WHEN** el usuario compra un plan en Android y la compra se completa
- **THEN** el sistema refleja el entitlement en el servidor y desbloquea las funciones de suscripción, igual que en iOS

#### Scenario: Restaurar compras en Android
- **WHEN** un usuario que ya compró en iOS o en otro dispositivo Android toca "Restaurar compras" en Android con la misma cuenta
- **THEN** el sistema recupera su suscripción y la marca como activa

#### Scenario: Gestionar la suscripción en Android
- **WHEN** un usuario con suscripción activa toca "Administrar suscripción" en Android
- **THEN** la app abre la página de suscripciones de Google Play, no la de Apple

### Requirement: Textos de la tienda según la plataforma
El sistema SHALL mostrar en el paywall, en el aviso al borrar la cuenta y en cualquier otro texto de suscripción el nombre y el medio de pago de la tienda de la plataforma en la que corre: "ID de Apple" y ajustes de Apple en iOS y macOS, y "cuenta de Google Play" y ajustes de Google Play en Android. Los textos SHALL existir en inglés, español y francés.

#### Scenario: Aviso legal del paywall en Android
- **WHEN** el usuario abre el paywall en Android
- **THEN** el aviso de renovación automática indica que el cobro se hace a su cuenta de Google Play y que se cancela desde los ajustes de Google Play, sin mencionar Apple

#### Scenario: Aviso al borrar la cuenta en Android
- **WHEN** un usuario con suscripción activa en Android confirma que quiere borrar su cuenta
- **THEN** el aviso le dice que borrar la cuenta no cancela su suscripción de Google Play y le ofrece abrir su gestión

## REMOVED Requirements

### Requirement: Sin compras en Android
**Reason**: Android sale a Google Play con compras desde el primer lanzamiento (change `add-android-release`).
**Migration**: Lo reemplaza el requirement "Compras en Android"; el proveedor de suscripciones se configura en Android con su propia llave pública.
