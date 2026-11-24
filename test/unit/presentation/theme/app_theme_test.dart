import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:newsreader/presentation/theme/app_theme.dart';

void main() {
  // Hover y foco son lo que hace distinguible lo clicable con mouse y teclado
  // (capability `macos-app-support`): deben verse en ambos temas, el foco debe
  // distinguirse del hover, y el foco usa el óxido de marca. Corren como
  // `testWidgets` porque el tema usa `google_fonts`, que necesita el entorno
  // de widgets para resolver las fuentes.
  for (final (name, getTheme) in <(String, ThemeData Function())>[
    ('claro', () => AppTheme.light),
    ('oscuro', () => AppTheme.dark),
  ]) {
    group('tema $name', () {
      testWidgets('el hover es visible', (tester) async {
        final theme = getTheme();

        expect(theme.hoverColor.a, greaterThanOrEqualTo(0.05));
      });

      testWidgets('el foco es más marcado que el hover', (tester) async {
        final theme = getTheme();

        expect(theme.focusColor.a, greaterThan(theme.hoverColor.a));
        expect(theme.focusColor.a, greaterThanOrEqualTo(0.12));
      });

      testWidgets('el foco usa el óxido de marca, no un gris', (tester) async {
        final theme = getTheme();
        final base = theme.extension<ReevoAccent>()!.unreadFavoriteAccent;

        expect(theme.focusColor.r, base.r);
        expect(theme.focusColor.g, base.g);
        expect(theme.focusColor.b, base.b);
      });

      testWidgets('el hover es neutro: no usa el óxido', (tester) async {
        final theme = getTheme();
        final base = theme.extension<ReevoAccent>()!.unreadFavoriteAccent;

        expect(
          theme.hoverColor.r == base.r &&
              theme.hoverColor.g == base.g &&
              theme.hoverColor.b == base.b,
          isFalse,
        );
      });
    });
  }
}
