import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:newsreader/core/config/app_config.dart';
import 'package:newsreader/core/navigation/external_link_launcher.dart';
import 'package:newsreader/l10n/app_localizations.dart';
import 'package:newsreader/presentation/app/desktop_commands.dart';

/// Barra de menús nativa de macOS (capability `macos-app-support`). En el resto
/// de plataformas es transparente: devuelve [child] sin montar nada.
///
/// Los ítems propios no conocen a las pantallas: emiten un [DesktopCommand] y
/// quien sabe ejecutarlo (`AdaptiveShell`) lo atiende. Sin sesión se
/// deshabilitan, porque no hay nada que sincronizar, buscar ni configurar.
/// Ver `openspec/changes/add-macos-support/design.md` (D7).
class DesktopMenuBar extends StatelessWidget {
  final DesktopCommands commands;
  final ExternalLinkLauncher externalLinkLauncher;
  final bool isSignedIn;
  final Widget child;

  const DesktopMenuBar({
    super.key,
    required this.commands,
    required this.externalLinkLauncher,
    required this.isSignedIn,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform != TargetPlatform.macOS) return child;

    final l10n = AppLocalizations.of(context);
    return PlatformMenuBar(menus: _menus(l10n), child: child);
  }

  List<PlatformMenuItem> _menus(AppLocalizations l10n) {
    VoidCallback? command(DesktopCommand command) =>
        isSignedIn ? () => commands.send(command) : null;

    return [
      PlatformMenu(
        label: l10n.appTitle,
        menus: [
          const PlatformProvidedMenuItem(
            type: PlatformProvidedMenuItemType.about,
          ),
          PlatformMenuItemGroup(
            members: [
              PlatformMenuItem(
                label: l10n.desktopMenuSettings,
                shortcut: const SingleActivator(
                  LogicalKeyboardKey.comma,
                  meta: true,
                ),
                onSelected: command(DesktopCommand.settings),
              ),
            ],
          ),
          const PlatformMenuItemGroup(
            members: [
              PlatformProvidedMenuItem(
                type: PlatformProvidedMenuItemType.servicesSubmenu,
              ),
            ],
          ),
          const PlatformMenuItemGroup(
            members: [
              PlatformProvidedMenuItem(type: PlatformProvidedMenuItemType.hide),
              PlatformProvidedMenuItem(
                type: PlatformProvidedMenuItemType.hideOtherApplications,
              ),
              PlatformProvidedMenuItem(
                type: PlatformProvidedMenuItemType.showAllApplications,
              ),
            ],
          ),
          const PlatformMenuItemGroup(
            members: [
              PlatformProvidedMenuItem(type: PlatformProvidedMenuItemType.quit),
            ],
          ),
        ],
      ),
      // Los ítems de Edición no declaran atajo propio a propósito: un atajo en
      // el menú nativo lo reclama el sistema antes que nadie, y `⌘C`/`⌘V`
      // dejarían de llegarle al `WKWebView` del artículo web. Los atajos de
      // texto siguen funcionando por los `Shortcuts` de Flutter; el menú solo
      // despacha el mismo `Intent` al widget con foco.
      PlatformMenu(
        label: l10n.desktopMenuEdit,
        menus: [
          PlatformMenuItemGroup(
            members: [
              _editItem(
                l10n.desktopMenuUndo,
                const UndoTextIntent(SelectionChangedCause.keyboard),
              ),
              _editItem(
                l10n.desktopMenuRedo,
                const RedoTextIntent(SelectionChangedCause.keyboard),
              ),
            ],
          ),
          PlatformMenuItemGroup(
            members: [
              _editItem(
                l10n.desktopMenuCut,
                const CopySelectionTextIntent.cut(
                  SelectionChangedCause.keyboard,
                ),
              ),
              _editItem(l10n.desktopMenuCopy, CopySelectionTextIntent.copy),
              _editItem(
                l10n.desktopMenuPaste,
                const PasteTextIntent(SelectionChangedCause.keyboard),
              ),
              _editItem(
                l10n.desktopMenuSelectAll,
                const SelectAllTextIntent(SelectionChangedCause.keyboard),
              ),
            ],
          ),
        ],
      ),
      PlatformMenu(
        label: l10n.desktopMenuView,
        menus: [
          PlatformMenuItemGroup(
            members: [
              PlatformMenuItem(
                label: l10n.desktopMenuSync,
                shortcut: const SingleActivator(
                  LogicalKeyboardKey.keyR,
                  meta: true,
                ),
                onSelected: command(DesktopCommand.sync),
              ),
              PlatformMenuItem(
                label: l10n.desktopMenuSearch,
                shortcut: const SingleActivator(
                  LogicalKeyboardKey.keyF,
                  meta: true,
                ),
                onSelected: command(DesktopCommand.search),
              ),
            ],
          ),
          const PlatformMenuItemGroup(
            members: [
              PlatformProvidedMenuItem(
                type: PlatformProvidedMenuItemType.toggleFullScreen,
              ),
            ],
          ),
        ],
      ),
      PlatformMenu(
        label: l10n.desktopMenuWindow,
        menus: const [
          PlatformMenuItemGroup(
            members: [
              PlatformProvidedMenuItem(
                type: PlatformProvidedMenuItemType.minimizeWindow,
              ),
              PlatformProvidedMenuItem(
                type: PlatformProvidedMenuItemType.zoomWindow,
              ),
            ],
          ),
          PlatformMenuItemGroup(
            members: [
              PlatformProvidedMenuItem(
                type: PlatformProvidedMenuItemType.arrangeWindowsInFront,
              ),
            ],
          ),
        ],
      ),
      PlatformMenu(
        label: l10n.desktopMenuHelp,
        menus: [
          _linkItem(l10n.desktopMenuSupport, AppConfig.supportUrl),
          PlatformMenuItemGroup(
            members: [
              _linkItem(l10n.paywallTermsLink, AppConfig.termsUrl),
              _linkItem(l10n.paywallPrivacyLink, AppConfig.privacyUrl),
            ],
          ),
        ],
      ),
    ];
  }

  PlatformMenuItem _linkItem(String label, String url) {
    return PlatformMenuItem(
      label: label,
      onSelected: () => externalLinkLauncher.open(url),
    );
  }

  PlatformMenuItem _editItem(String label, Intent intent) {
    return PlatformMenuItem(
      label: label,
      onSelected: () {
        final focusContext = FocusManager.instance.primaryFocus?.context;
        if (focusContext != null) Actions.maybeInvoke(focusContext, intent);
      },
    );
  }
}
