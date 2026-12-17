## ADDED Requirements

### Requirement: Compras de Google Play comparten el entitlement pro
El sistema SHALL tratar las suscripciones compradas en Google Play igual que las de Apple: el mismo entitlement `pro`, el mismo `user_id` de Supabase como identificador del cliente ante RevenueCat y la misma tabla `entitlements` como fuente de verdad del servidor. El servidor SHALL NOT distinguir la tienda de origen para decidir si un usuario tiene suscripción activa.

#### Scenario: Compra en Android refleja el entitlement en el servidor
- **WHEN** un usuario compra una suscripción en Android y el cliente pide sincronizar el entitlement
- **THEN** la fila de `entitlements` del usuario queda activa y las Edge Functions que consultan la suscripción lo reconocen

#### Scenario: Suscripción de iOS reconocida en Android
- **WHEN** un usuario con suscripción activa comprada en iOS inicia sesión con la misma cuenta en Android
- **THEN** el sistema lo trata como suscrito sin pedirle comprar de nuevo

#### Scenario: Suscripción de Android reconocida en iOS
- **WHEN** un usuario con suscripción activa comprada en Android inicia sesión con la misma cuenta en iOS o macOS
- **THEN** el sistema lo trata como suscrito sin pedirle comprar de nuevo

### Requirement: Cambios del estado de la suscripción de Google Play llegan al servidor
El sistema SHALL recibir las renovaciones, cancelaciones, expiraciones y reembolsos de las suscripciones de Google Play mediante las notificaciones de servidor de Google Play enviadas a RevenueCat, que dispara el webhook existente. Un fallo de esas notificaciones SHALL repararse con la sincronización inmediata tras comprar o restaurar.

#### Scenario: Suscripción de Android expira
- **WHEN** una suscripción de Google Play expira o se cancela y Google notifica el cambio
- **THEN** la fila de `entitlements` del usuario pasa a inactiva

#### Scenario: Notificaciones de Google no configuradas o retrasadas
- **WHEN** las notificaciones de servidor de Google Play no han llegado todavía
- **THEN** una compra o restauración sigue reflejándose en `entitlements` porque el cliente sincroniza el entitlement justo después
