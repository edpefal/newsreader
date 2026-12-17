## ADDED Requirements

### Requirement: Abrir otro artículo desde el resumen reemplaza el abierto
En el layout de dos paneles de Resúmenes, el sistema SHALL permitir abrir un artículo desde el resumen mientras otro ya está abierto en el panel derecho, y SHALL reemplazar el lector abierto por el del nuevo artículo, manteniendo visible el resumen a la izquierda. La ruta del lector SHALL depender únicamente del artículo elegido y de la tab, no de qué artículo estuviera abierto antes.

#### Scenario: Segundo artículo con uno ya abierto
- **WHEN** el usuario tiene el artículo A abierto en el panel derecho de Resúmenes y toca la fila del artículo B en el resumen
- **THEN** el panel derecho muestra el lector del artículo B, la ubicación es `/summaries/article/B` y no se muestra ningún error de navegación

#### Scenario: Volver tras cambiar de artículo
- **WHEN** el usuario abrió el artículo A, luego el B, y vuelve atrás
- **THEN** no queda ningún artículo anterior apilado: el panel derecho vuelve al estado vacío de la tab

#### Scenario: Primer artículo desde el resumen
- **WHEN** el usuario toca la fila de un artículo sin tener ninguno abierto
- **THEN** el panel derecho muestra el lector de ese artículo y la ubicación es `/summaries/article/<id>`

#### Scenario: Resumen abierto desde el Inbox
- **WHEN** el usuario toca la fila de un artículo en el detalle de un resumen abierto desde la tarjeta del Inbox
- **THEN** el lector se abre en la ruta que cuelga de ese resumen (`/summary/<id>/article/<id>`)
