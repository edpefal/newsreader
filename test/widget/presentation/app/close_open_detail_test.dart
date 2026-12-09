import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:newsreader/presentation/app/close_open_detail.dart';

void main() {
  late GoRouter router;

  Future<void> pump(WidgetTester tester, String initialLocation) async {
    router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => const _Page('lista'),
          routes: [
            GoRoute(
              path: 'article/:id',
              builder: (_, __) => const _Page('detalle'),
            ),
          ],
        ),
        GoRoute(path: '/sources', builder: (_, __) => const _Page('fuentes')),
      ],
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
  }

  testWidgets('con un detalle abierto vuelve a la raíz de la tab', (
    tester,
  ) async {
    await pump(tester, '/');
    router.push('/article/1');
    await tester.pumpAndSettle();
    expect(find.text('detalle'), findsOneWidget);

    closeOpenDetail(tester.element(find.text('detalle')));
    await tester.pumpAndSettle();

    expect(find.text('lista'), findsOneWidget);
  });

  testWidgets('en la raíz de una tab no hace nada', (tester) async {
    await pump(tester, '/');

    closeOpenDetail(tester.element(find.text('lista')));
    await tester.pumpAndSettle();

    expect(find.text('lista'), findsOneWidget);
  });

  testWidgets('en la raíz de otra tab tampoco hace nada', (tester) async {
    await pump(tester, '/sources');

    closeOpenDetail(tester.element(find.text('fuentes')));
    await tester.pumpAndSettle();

    expect(find.text('fuentes'), findsOneWidget);
  });
}

class _Page extends StatelessWidget {
  final String label;

  const _Page(this.label);

  @override
  Widget build(BuildContext context) => Scaffold(body: Text(label));
}
