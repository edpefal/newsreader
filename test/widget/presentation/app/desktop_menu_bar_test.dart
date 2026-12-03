import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:newsreader/core/config/app_config.dart';
import 'package:newsreader/core/navigation/external_link_launcher.dart';
import 'package:newsreader/l10n/app_localizations.dart';
import 'package:newsreader/presentation/app/desktop_commands.dart';
import 'package:newsreader/presentation/app/desktop_menu_bar.dart';

import '../../../support/pump_localized_app.dart';

class MockExternalLinkLauncher extends Mock implements ExternalLinkLauncher {}

/// Delegado que registra los menús en vez de mandarlos al sistema.
class _RecordingMenuDelegate implements PlatformMenuDelegate {
  List<PlatformMenuItem> menus = const [];
  int setMenusCalls = 0;

  @override
  void setMenus(List<PlatformMenuItem> topLevelMenus) {
    setMenusCalls++;
    menus = topLevelMenus;
  }

  @override
  void clearMenus() => menus = const [];

  @override
  bool debugLockDelegate(BuildContext context) => true;

  @override
  bool debugUnlockDelegate(BuildContext context) => true;
}

Iterable<PlatformMenuItem> _flatten(Iterable<PlatformMenuItem> items) sync* {
  for (final item in items) {
    yield item;
    if (item is PlatformMenu) yield* _flatten(item.menus);
    if (item is PlatformMenuItemGroup) yield* _flatten(item.members);
  }
}

void main() {
  late _RecordingMenuDelegate delegate;
  late PlatformMenuDelegate originalDelegate;
  late DesktopCommands commands;
  late MockExternalLinkLauncher launcher;
  final l10n = lookupAppLocalizations(testLocale);

  setUp(() {
    delegate = _RecordingMenuDelegate();
    commands = DesktopCommands();
    launcher = MockExternalLinkLauncher();
    when(() => launcher.open(any())).thenAnswer((_) async {});
  });

  tearDown(() => commands.dispose());

  Future<void> pumpMenuBar(
    WidgetTester tester, {
    bool isSignedIn = true,
    Widget child = const SizedBox(),
  }) async {
    originalDelegate = tester.binding.platformMenuDelegate;
    tester.binding.platformMenuDelegate = delegate;
    addTearDown(() => tester.binding.platformMenuDelegate = originalDelegate);
    await tester.pumpWidget(
      MaterialApp(
        locale: testLocale,
        localizationsDelegates: testLocalizationsDelegates,
        supportedLocales: testSupportedLocales,
        home: DesktopMenuBar(
          commands: commands,
          externalLinkLauncher: launcher,
          isSignedIn: isSignedIn,
          child: Scaffold(body: child),
        ),
      ),
    );
    await tester.pump();
  }

  PlatformMenuItem item(String label) =>
      _flatten(delegate.menus).firstWhere((i) => i.label == label);

  /// Corre [body] con la plataforma forzada a macOS y la restaura siempre.
  Future<void> onMacOS(Future<void> Function() body) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      await body();
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  }

  group('en macOS', () {
    testWidgets('muestra los menús de una app de Mac, en ese orden', (
      tester,
    ) async {
      await onMacOS(() async {
        await pumpMenuBar(tester);

        expect(delegate.menus.map((m) => m.label), [
          l10n.appTitle,
          l10n.desktopMenuEdit,
          l10n.desktopMenuView,
          l10n.desktopMenuWindow,
          l10n.desktopMenuHelp,
        ]);
      });
    });

    testWidgets('Sincronizar es ⌘R, Buscar es ⌘F y Ajustes es ⌘,', (
      tester,
    ) async {
      await onMacOS(() async {
        await pumpMenuBar(tester);

        for (final (label, key) in [
          (l10n.desktopMenuSync, LogicalKeyboardKey.keyR),
          (l10n.desktopMenuSearch, LogicalKeyboardKey.keyF),
          (l10n.desktopMenuSettings, LogicalKeyboardKey.comma),
        ]) {
          final shortcut = item(label).shortcut! as SingleActivator;
          expect(shortcut.trigger, key, reason: label);
          expect(shortcut.meta, isTrue, reason: label);
          expect(shortcut.control, isFalse, reason: label);
        }
      });
    });

    testWidgets('con sesión, cada ítem emite su comando', (tester) async {
      await onMacOS(() async {
        await pumpMenuBar(tester);
        final received = <DesktopCommand>[];
        commands.stream.listen(received.add);

        item(l10n.desktopMenuSync).onSelected!();
        item(l10n.desktopMenuSearch).onSelected!();
        item(l10n.desktopMenuSettings).onSelected!();
        await tester.pump();

        expect(received, [
          DesktopCommand.sync,
          DesktopCommand.search,
          DesktopCommand.settings,
        ]);
      });
    });

    testWidgets('sin sesión los ítems propios están deshabilitados', (
      tester,
    ) async {
      await onMacOS(() async {
        await pumpMenuBar(tester, isSignedIn: false);

        expect(item(l10n.desktopMenuSync).onSelected, isNull);
        expect(item(l10n.desktopMenuSearch).onSelected, isNull);
        expect(item(l10n.desktopMenuSettings).onSelected, isNull);
      });
    });

    testWidgets('se habilitan al iniciar sesión', (tester) async {
      await onMacOS(() async {
        await pumpMenuBar(tester, isSignedIn: false);
        expect(item(l10n.desktopMenuSync).onSelected, isNull);

        await pumpMenuBar(tester, isSignedIn: true);

        expect(item(l10n.desktopMenuSync).onSelected, isNotNull);
      });
    });

    testWidgets('el menú Ayuda abre soporte, términos y privacidad', (
      tester,
    ) async {
      await onMacOS(() async {
        await pumpMenuBar(tester);

        item(l10n.desktopMenuSupport).onSelected!();
        item(l10n.paywallTermsLink).onSelected!();
        item(l10n.paywallPrivacyLink).onSelected!();

        verifyInOrder([
          () => launcher.open(AppConfig.supportUrl),
          () => launcher.open(AppConfig.termsUrl),
          () => launcher.open(AppConfig.privacyUrl),
        ]);
      });
    });

    testWidgets('Seleccionar todo del menú actúa sobre el campo con foco', (
      tester,
    ) async {
      await onMacOS(() async {
        final controller = TextEditingController(text: 'hola mundo');
        addTearDown(controller.dispose);
        await pumpMenuBar(tester, child: TextField(controller: controller));
        await tester.tap(find.byType(TextField));
        await tester.pump();

        item(l10n.desktopMenuSelectAll).onSelected!();
        await tester.pump();

        expect(controller.selection.baseOffset, 0);
        expect(controller.selection.extentOffset, 'hola mundo'.length);
      });
    });

    testWidgets('Copiar del menú no falla sin campo con foco', (tester) async {
      await onMacOS(() async {
        await pumpMenuBar(tester);

        expect(() => item(l10n.desktopMenuCopy).onSelected!(), returnsNormally);
      });
    });

    testWidgets('⌘A en un campo de texto sigue seleccionando todo', (
      tester,
    ) async {
      await onMacOS(() async {
        final controller = TextEditingController(text: 'hola mundo');
        addTearDown(controller.dispose);
        await pumpMenuBar(tester, child: TextField(controller: controller));
        await tester.tap(find.byType(TextField));
        await tester.pump();

        await tester.sendKeyDownEvent(LogicalKeyboardKey.meta);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.meta);
        await tester.pump();

        expect(controller.selection.baseOffset, 0);
        expect(controller.selection.extentOffset, 'hola mundo'.length);
      });
    });
  });

  group('fuera de macOS', () {
    for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
      testWidgets('no monta la barra de menús en $platform', (tester) async {
        debugDefaultTargetPlatformOverride = platform;
        try {
          await pumpMenuBar(tester, child: const Text('contenido'));

          expect(delegate.setMenusCalls, 0);
          expect(find.text('contenido'), findsOneWidget);
        } finally {
          debugDefaultTargetPlatformOverride = null;
        }
      });
    }
  });
}
