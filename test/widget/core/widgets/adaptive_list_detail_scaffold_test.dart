import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:newsreader/core/widgets/adaptive_list_detail_scaffold.dart';

void main() {
  testWidgets('muestra la lista y el detalle simultáneamente', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AdaptiveListDetailScaffold(
            list: Text('Lista'),
            detail: Text('Detalle'),
          ),
        ),
      ),
    );

    expect(find.text('Lista'), findsOneWidget);
    expect(find.text('Detalle'), findsOneWidget);
  });

  testWidgets('el panel de lista respeta el ancho fijo configurado', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AdaptiveListDetailScaffold(
            listWidth: 300,
            list: ColoredBox(key: Key('list'), color: Colors.red),
            detail: ColoredBox(key: Key('detail'), color: Colors.blue),
          ),
        ),
      ),
    );

    final listSize = tester.getSize(find.byKey(const Key('list')));
    expect(listSize.width, 300);
  });

  group('onEscape', () {
    Widget subject({VoidCallback? onEscape}) => MaterialApp(
      home: Scaffold(
        body: AdaptiveListDetailScaffold(
          list: const Text('Lista'),
          detail: const Text('Detalle'),
          onEscape: onEscape,
        ),
      ),
    );

    testWidgets('Esc invoca onEscape sin que nada tenga el foco', (
      tester,
    ) async {
      var calls = 0;
      await tester.pumpWidget(subject(onEscape: () => calls++));

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);

      expect(calls, 1);
    });

    testWidgets('Esc no hace nada si no se pasa onEscape', (tester) async {
      await tester.pumpWidget(subject());

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);

      expect(find.text('Detalle'), findsOneWidget);
    });
  });
}
