import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:newsreader/core/domain/entities/article.dart';
import 'package:newsreader/features/summaries/presentation/widgets/summary_article_row.dart';

Article _article(String id) => Article(
  id: id,
  sourceId: 's1',
  sourceName: 'Newsletter',
  title: 'Artículo $id',
  publishedAt: DateTime(2024, 1, 15),
  articleUrl: 'https://example.com/$id',
);

void main() {
  // Reproduce la estructura de la tab Resúmenes en ventana ancha: la lista
  // (con las filas de artículo) vive en el panel izquierdo del `ShellRoute` y
  // sigue visible cuando ya hay un artículo abierto en el panel derecho.
  Future<GoRouter> pumpSummariesBranch(WidgetTester tester) async {
    tester.view
      ..physicalSize = const Size(1200, 800)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = GoRouter(
      initialLocation: '/summaries',
      routes: [
        ShellRoute(
          builder: (context, state, child) => Scaffold(
            body: Row(
              children: [
                SizedBox(
                  width: 480,
                  child: Column(
                    children: [
                      SummaryArticleRow(
                        article: _article('A'),
                        articleBasePath: '/summaries',
                      ),
                      SummaryArticleRow(
                        article: _article('B'),
                        articleBasePath: '/summaries',
                      ),
                    ],
                  ),
                ),
                Expanded(child: child),
              ],
            ),
          ),
          routes: [
            GoRoute(
              path: '/summaries',
              builder: (_, __) => const Text('nada abierto'),
              routes: [
                GoRoute(
                  path: 'article/:articleId',
                  builder: (_, state) =>
                      Text('abierto ${state.pathParameters['articleId']}'),
                ),
              ],
            ),
          ],
        ),
      ],
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    return router;
  }

  String location(GoRouter router) =>
      router.routeInformationProvider.value.uri.path;

  testWidgets('abre el artículo tocado', (tester) async {
    final router = await pumpSummariesBranch(tester);

    await tester.tap(find.text('Artículo A'));
    await tester.pumpAndSettle();

    expect(find.text('abierto A'), findsOneWidget);
    expect(location(router), '/summaries/article/A');
  });

  testWidgets('con un artículo abierto, tocar otro lo reemplaza', (
    tester,
  ) async {
    final router = await pumpSummariesBranch(tester);
    await tester.tap(find.text('Artículo A'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Artículo B'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('abierto B'), findsOneWidget);
    expect(find.text('abierto A'), findsNothing);
    expect(location(router), '/summaries/article/B');
  });

  testWidgets('tras cambiar de artículo, volver deja el panel vacío', (
    tester,
  ) async {
    final router = await pumpSummariesBranch(tester);
    await tester.tap(find.text('Artículo A'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Artículo B'));
    await tester.pumpAndSettle();

    router.pop();
    await tester.pumpAndSettle();

    expect(find.text('nada abierto'), findsOneWidget);
    expect(location(router), '/summaries');
  });
}
