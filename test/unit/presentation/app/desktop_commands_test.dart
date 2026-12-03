import 'package:flutter_test/flutter_test.dart';

import 'package:newsreader/presentation/app/desktop_commands.dart';

void main() {
  late DesktopCommands sut;

  setUp(() => sut = DesktopCommands());
  tearDown(() => sut.dispose());

  test('emite cada comando a todos los suscriptores', () async {
    final first = <DesktopCommand>[];
    final second = <DesktopCommand>[];
    sut.stream.listen(first.add);
    sut.stream.listen(second.add);

    sut.send(DesktopCommand.sync);
    sut.send(DesktopCommand.search);
    sut.send(DesktopCommand.settings);
    await Future<void>.delayed(Duration.zero);

    const expected = [
      DesktopCommand.sync,
      DesktopCommand.search,
      DesktopCommand.settings,
    ];
    expect(first, expected);
    expect(second, expected);
  });

  test('deja de emitir a un suscriptor tras cancelar su suscripción', () async {
    final received = <DesktopCommand>[];
    final subscription = sut.stream.listen(received.add);

    sut.send(DesktopCommand.sync);
    await Future<void>.delayed(Duration.zero);
    await subscription.cancel();
    sut.send(DesktopCommand.search);
    await Future<void>.delayed(Duration.zero);

    expect(received, [DesktopCommand.sync]);
  });

  test('un comando sin suscriptores se descarta, no se acumula', () async {
    sut.send(DesktopCommand.sync);

    final received = <DesktopCommand>[];
    sut.stream.listen(received.add);
    await Future<void>.delayed(Duration.zero);

    expect(received, isEmpty);
  });
}
