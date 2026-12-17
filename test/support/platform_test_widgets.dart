import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart' as ft;

/// `testWidgets` que fuerza la plataforma y la restaura siempre al terminar.
///
/// En `flutter_test` la plataforma por defecto es Android, no la del equipo
/// anfitrión; los tests de pantallas con textos o botones por plataforma
/// (login, paywall, borrado de cuenta) asumen iOS salvo que pidan otra. El
/// override se restaura dentro del cuerpo del test porque Flutter verifica que
/// no quede ninguna variable de depuración modificada antes de los `tearDown`.
void testWidgets(
  String description,
  ft.WidgetTesterCallback callback, {
  TargetPlatform platform = TargetPlatform.iOS,
}) {
  ft.testWidgets(description, (tester) async {
    debugDefaultTargetPlatformOverride = platform;
    try {
      await callback(tester);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
