## 1. Reproducir el bug

- [x] 1.1 Escribir un widget test que replique la estructura de la tab Resúmenes en ventana ancha (lista de filas dentro de un `ShellRoute`, lector a la derecha), abra un artículo, toque otro y verifique que el lector del segundo se muestra; comprobar que falla con el código actual y que la ubicación resultante es `/summaries/article/A/article/B`

## 2. Corregir

- [x] 2.1 Agregar `articleBasePath` obligatorio a `SummaryArticleRow` y componer la ruta con él, sin leer `GoRouterState`
- [x] 2.2 Pasar `articleBasePath` por `SummarySourceCard`, `SummaryDetailBody`, `SummaryDetailScreen`, `SummariesScreen` y `SummariesView`
- [x] 2.3 En `router.dart`, pasar `/summaries` a la tab Resúmenes y `/summary/${summary.id}` al detalle abierto desde el Inbox
- [x] 2.4 Agregar la base de ruta a las construcciones existentes en los tests de `features/summaries` y ver el test de 1.1 en verde

## 3. Verificar

- [x] 3.1 Correr `flutter analyze` y `flutter test` sin fallos
- [x] 3.2 Pedir al usuario que verifique en la Mac (o en iPad) que abrir un artículo del resumen y luego otro reemplaza el lector sin error, y que el detalle de un resumen abierto desde el Inbox sigue abriendo sus artículos
- [x] 3.3 Confirmar con el usuario que todas las tareas están verificadas antes de archivar el change en el mismo PR final
