## ADDED Requirements

### Requirement: Errores del stream de sesión
El sistema SHALL manejar los errores que emite el stream de cambios de sesión sin que escapen como excepciones no manejadas. Un fallo de red al refrescar la sesión se ignora, porque el SDK de autenticación reintenta solo. Cualquier otro error se reporta al proveedor de observabilidad con nivel de error, no fatal.

#### Scenario: Refresco de sesión sin conexión
- **WHEN** el stream de sesión emite un error de red porque el refresco del token falló sin conexión
- **THEN** el sistema no reporta nada al proveedor de observabilidad y la app sigue funcionando

#### Scenario: Error inesperado del stream de sesión
- **WHEN** el stream de sesión emite un error que no es de red
- **THEN** el proveedor de observabilidad recibe un reporte con nivel de error (no fatal) y la app sigue funcionando
