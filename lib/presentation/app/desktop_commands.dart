import 'dart:async';

/// Acciones de la app que se disparan desde la barra de menús de macOS.
enum DesktopCommand { sync, search, settings }

/// Canal entre la barra de menús (que no conoce las pantallas) y quien sabe
/// ejecutar cada acción (`AdaptiveShell`). Es un broadcast sin memoria: un
/// comando emitido sin suscriptores se descarta, para que un atajo no se
/// ejecute más tarde, cuando ya nadie lo espera. Ver
/// `openspec/changes/add-macos-support/design.md` (D7).
class DesktopCommands {
  final _controller = StreamController<DesktopCommand>.broadcast();

  Stream<DesktopCommand> get stream => _controller.stream;

  void send(DesktopCommand command) => _controller.add(command);

  void dispose() => _controller.close();
}
