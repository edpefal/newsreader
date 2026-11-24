import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Invoca [onEscape] al presionar `Esc` con el foco en [child] o sin ningún
/// elemento enfocado. No recibe la tecla si el foco está fuera (por ejemplo,
/// en el campo de búsqueda del AppBar) ni dentro de un diálogo, que ya se
/// cierra solo con `Esc`.
class EscapeShortcut extends StatelessWidget {
  final VoidCallback onEscape;
  final Widget child;

  const EscapeShortcut({
    super.key,
    required this.onEscape,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    // `CallbackShortcuts` solo recibe teclas si el foco está en su subárbol,
    // y tras un clic en una fila puede no haber ningún nodo enfocado: el
    // `FocusScope` autoenfocado garantiza un foco dentro de este widget. El
    // autofoco solo aplica al montarse, así que no le quita el foco a un campo
    // que se enfoca después (la búsqueda del AppBar).
    return CallbackShortcuts(
      bindings: {const SingleActivator(LogicalKeyboardKey.escape): onEscape},
      child: FocusScope(autofocus: true, child: child),
    );
  }
}
