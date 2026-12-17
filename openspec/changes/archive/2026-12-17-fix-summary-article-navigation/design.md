## Context

`SummaryArticleRow._openArticle` arma la ruta con `joinRoutePath(GoRouterState.of(context).uri.path, 'article/<id>')`. En go_router, `uri.path` es la **ubicación completa actual**. En la tab Resúmenes en dos paneles, la lista (el resumen con sus filas) se construye dentro del `ShellRoute` y sigue visible con un artículo ya abierto, así que con `/summaries/article/A` activa, tocar otro artículo produce `/summaries/article/A/article/B`, una ruta que no existe. Con un test que replica esa estructura se verificó que navega exactamente a esa ubicación.

Favoritos no lo sufre porque usa una ruta absoluta (`'/favorites/article/${id}'`). Fuentes tampoco: ahí el artículo reemplaza al detalle de la fuente, y sus filas dejan de estar en pantalla.

## Goals / Non-Goals

**Goals:**
- Que la ruta del lector no dependa de qué haya abierto antes.
- Que el compilador impida volver a olvidar la base.

**Non-Goals:**
- Cambiar el estado vacío del panel derecho de Resúmenes (decisión de producto, en el backlog).
- Tocar `SourceDetailScreen`, que usa el mismo patrón pero no manifiesta el bug.

## Decisions

### Ruta base explícita y obligatoria

`SummaryArticleRow` recibe `articleBasePath` y compone `<articleBasePath>/article/<id>`. El valor baja como parámetro obligatorio por `SummariesScreen` → `SummariesView` → `SummaryDetailBody` → `SummarySourceCard` → `SummaryArticleRow`, y por `SummaryDetailScreen` → `SummaryDetailBody`. El router lo fija: `/summaries` para la tab y `/summary/${summary.id}` para el detalle abierto desde el Inbox. Al ser obligatorio, un uso nuevo que no lo pase no compila.

*Alternativa descartada:* leer `GoRouterState.matchedLocation` en vez de `uri.path`. No se probó, y su valor para un `ShellRoute` sin path propio no es evidente; depender de eso dejaría la corrección apoyada en un detalle de go_router. La ruta explícita es la misma técnica que ya usa Favoritos.

*Alternativa descartada:* un `InheritedWidget` con la base. Evita el parámetro en cuatro widgets, pero esconde de dónde sale la ruta y no la hace obligatoria.

## Risks / Trade-offs

- [El parámetro cruza cuatro widgets] → es mecánico y el compilador lo exige; a cambio no hay estado oculto.
- [`SourceDetailScreen` conserva el patrón frágil] → hoy no falla porque el artículo reemplaza al detalle; si algún día su lista queda visible junto a un artículo abierto, aparecería el mismo bug. Se deja anotado en lugar de ampliar este change.
