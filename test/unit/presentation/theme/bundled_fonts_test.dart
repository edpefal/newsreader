import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:newsreader/presentation/theme/app_theme.dart';

final _weightNames = {
  FontWeight.w400: 'Regular',
  FontWeight.w500: 'Medium',
  FontWeight.w600: 'SemiBold',
  FontWeight.w700: 'Bold',
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // `google_fonts` busca cada peso en `google_fonts/<Familia>-<Peso>.ttf`; si
  // falta y la descarga en ejecución está desactivada, el texto cae a la
  // fuente del sistema. Este test revisa que cada peso que usa el tema esté
  // empaquetado.
  for (final theme in {
    'light': AppTheme.light,
    'dark': AppTheme.dark,
  }.entries) {
    test(
      'el tema ${theme.key} usa solo pesos de fuente empaquetados',
      () async {
        final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
        final assets = manifest.listAssets().toSet();
        final textTheme = theme.value.textTheme;
        final styles = [
          textTheme.displayLarge,
          textTheme.displayMedium,
          textTheme.displaySmall,
          textTheme.headlineLarge,
          textTheme.headlineMedium,
          textTheme.headlineSmall,
          textTheme.titleLarge,
          textTheme.titleMedium,
          textTheme.titleSmall,
          textTheme.bodyLarge,
          textTheme.bodyMedium,
          textTheme.bodySmall,
          textTheme.labelLarge,
          textTheme.labelMedium,
          textTheme.labelSmall,
        ];

        for (final style in styles) {
          final family = style!.fontFamily!.split('_').first;
          expect(
            ['Newsreader', 'IBMPlexSans'],
            contains(family),
            reason: 'familia inesperada: ${style.fontFamily}',
          );
          final weight = style.fontWeight ?? FontWeight.w400;
          final file = 'google_fonts/$family-${_weightNames[weight]}.ttf';
          expect(assets, contains(file), reason: 'falta $file');
        }
      },
    );
  }
}
