import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:newsreader/core/widgets/escape_shortcut.dart';

void main() {
  Widget subject({
    required VoidCallback onEscape,
    Widget above = const SizedBox(),
  }) => MaterialApp(
    home: Scaffold(
      body: Column(
        children: [
          above,
          Expanded(
            child: EscapeShortcut(
              onEscape: onEscape,
              child: const Text('contenido'),
            ),
          ),
        ],
      ),
    ),
  );

  testWidgets('Esc invoca onEscape sin que nada tenga el foco', (tester) async {
    var calls = 0;
    await tester.pumpWidget(subject(onEscape: () => calls++));

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);

    expect(calls, 1);
  });

  testWidgets('otras teclas no invocan onEscape', (tester) async {
    var calls = 0;
    await tester.pumpWidget(subject(onEscape: () => calls++));

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);

    expect(calls, 0);
  });

  testWidgets('Esc en un campo de texto fuera del widget no lo invoca', (
    tester,
  ) async {
    var calls = 0;
    await tester.pumpWidget(
      subject(onEscape: () => calls++, above: const TextField()),
    );
    // Como en la app: la búsqueda se enfoca después de que el widget ya está
    // montado (con `⌘F` o con el ícono de buscar).
    await tester.tap(find.byType(TextField));
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);

    expect(calls, 0);
  });

  testWidgets('muestra su contenido', (tester) async {
    await tester.pumpWidget(subject(onEscape: () {}));

    expect(find.text('contenido'), findsOneWidget);
  });
}
