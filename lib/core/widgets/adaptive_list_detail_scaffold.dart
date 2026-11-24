import 'package:flutter/material.dart';

import 'package:newsreader/core/widgets/escape_shortcut.dart';

/// Layout de dos paneles (lista fija a la izquierda, detalle a la derecha)
/// usado por las tabs principales en anchos "expanded" (ver
/// `WindowSizeClass`). En anchos "compact" no se usa este widget: el
/// `ShellRoute` de la branch devuelve `child` directamente para reproducir
/// el push de pantalla completa existente.
class AdaptiveListDetailScaffold extends StatelessWidget {
  final Widget list;
  final Widget detail;
  final double listWidth;

  /// Se invoca al presionar `Esc` con el foco en cualquiera de los dos
  /// paneles (o sin ningún elemento enfocado), para cerrar el detalle abierto.
  /// No recibe la tecla si el foco está fuera del scaffold (por ejemplo, en el
  /// campo de búsqueda del AppBar) ni dentro de un diálogo, que ya se cierra
  /// solo con `Esc`.
  final VoidCallback? onEscape;

  const AdaptiveListDetailScaffold({
    super.key,
    required this.list,
    required this.detail,
    this.listWidth = 380,
    this.onEscape,
  });

  @override
  Widget build(BuildContext context) {
    final content = Row(
      children: [
        SizedBox(width: listWidth, child: list),
        const VerticalDivider(width: 1),
        Expanded(child: detail),
      ],
    );
    final onEscape = this.onEscape;
    if (onEscape == null) return content;
    return EscapeShortcut(onEscape: onEscape, child: content);
  }
}
