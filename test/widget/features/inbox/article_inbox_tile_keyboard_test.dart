import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:newsreader/core/domain/entities/article.dart';
import 'package:newsreader/features/inbox/presentation/widgets/article_inbox_tile.dart';
import 'package:newsreader/presentation/theme/app_theme.dart';

import '../../../support/pump_localized_app.dart';

Article _article(int n) => Article(
  id: 'a$n',
  sourceId: 's1',
  sourceName: 'Newsletter',
  title: 'Artículo $n',
  publishedAt: DateTime(2024, 1, 15),
  articleUrl: 'https://example.com/$n',
);

/// Id del artículo de la fila que tiene el foco ahora mismo, o `null`.
String? _focusedArticleId() => FocusManager.instance.primaryFocus?.context
    ?.findAncestorWidgetOfExactType<ArticleInboxTile>()
    ?.article
    .id;

void main() {
  late List<String> opened;

  setUp(() => opened = []);

  Future<void> pumpList(WidgetTester tester, {int count = 3}) async {
    tester.view
      ..physicalSize = const Size(800, 600)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: testLocale,
        localizationsDelegates: testLocalizationsDelegates,
        supportedLocales: testSupportedLocales,
        home: Scaffold(
          body: ListView(
            children: [
              for (var i = 0; i < count; i++)
                ArticleInboxTile(
                  article: _article(i),
                  onTap: () => opened.add('a$i'),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> onMacOS(Future<void> Function() body) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      await body();
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  }

  testWidgets(
    'Tab enfoca la primera fila y la flecha abajo pasa a la siguiente',
    (tester) async {
      await onMacOS(() async {
        await pumpList(tester);

        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        expect(_focusedArticleId(), 'a0');

        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        expect(_focusedArticleId(), 'a1');

        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        expect(_focusedArticleId(), 'a0');
      });
    },
  );

  testWidgets('Enter abre la fila enfocada, como un clic', (tester) async {
    await onMacOS(() async {
      await pumpList(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);

      expect(opened, ['a1']);
    });
  });

  testWidgets('la fila enfocada se mantiene visible al bajar por la lista', (
    tester,
  ) async {
    await onMacOS(() async {
      await pumpList(tester, count: 40);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);

      for (var i = 0; i < 25; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
      }

      expect(_focusedArticleId(), 'a25');
      final rect = tester.getRect(find.text('Artículo 25'));
      expect(rect.top, greaterThanOrEqualTo(0));
      expect(rect.bottom, lessThanOrEqualTo(600));
    });
  });

  testWidgets('Esc cierra un diálogo abierto', (tester) async {
    await onMacOS(() async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => const AlertDialog(content: Text('Diálogo')),
                ),
                child: const Text('Abrir'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();
      expect(find.text('Diálogo'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();

      expect(find.text('Diálogo'), findsNothing);
    });
  });
}
