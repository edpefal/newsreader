## Why

En la tab Resúmenes con la ventana a 840dp o más, abrir un artículo del resumen y luego tocar otro lanza `GoException: no routes for location: /summaries/article/<A>/article/<B>` y la app muestra la página de error en vez del segundo artículo. Lo encontró el usuario probando la app de Mac (change `add-macos-support`), pero no es de macOS: ocurre igual en iPad y en cualquier ventana ancha.

## What Changes

- Las filas de artículo del resumen dejan de deducir la ruta del lector a partir de la ubicación actual y reciben una ruta base explícita (`/summaries` en la tab Resúmenes, `/summary/<id>` en el detalle del resumen abierto desde el Inbox), igual que ya hace Favoritos con rutas absolutas.
- Tocar un segundo artículo con otro ya abierto en el panel derecho lo reemplaza, sin errores y sin apilar rutas.
- Fuera de alcance: el estado vacío del panel derecho de Resúmenes (con un solo resumen no tiene nada que mostrar hasta abrir un artículo). Es una decisión de producto que queda en el backlog.

## Capabilities

### New Capabilities

(ninguna)

### Modified Capabilities

- `adaptive-master-detail`: se agrega el requirement de que, en Resúmenes con dos paneles, abrir otro artículo con uno ya abierto lo reemplaza.

## Impact

- `lib/features/summaries/presentation/` (`SummariesScreen`, `SummariesView`, `SummaryDetailScreen`, `SummaryDetailBody`, `SummarySourceCard`, `SummaryArticleRow`) y `lib/presentation/app/router.dart`. Sin cambios de dependencias, de datos ni de servidor.
- Tests de widgets de `features/summaries` (se agrega la base de ruta a las construcciones existentes y un test que reproduce el bug).
