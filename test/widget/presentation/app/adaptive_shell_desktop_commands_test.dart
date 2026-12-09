import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

import 'package:newsreader/core/feed/feed_sync_trigger.dart';
import 'package:newsreader/core/navigation/app_navigator.dart';
import 'package:newsreader/features/archive/presentation/cubit/archive_cubit.dart';
import 'package:newsreader/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:newsreader/features/inbox/presentation/cubit/inbox_cubit.dart';
import 'package:newsreader/features/sources/presentation/cubit/sources_cubit.dart';
import 'package:newsreader/features/summaries/presentation/cubit/summaries_cubit.dart';
import 'package:newsreader/presentation/app/adaptive_shell.dart';
import 'package:newsreader/presentation/app/desktop_commands.dart';

import '../../../support/pump_localized_app.dart';

class MockInboxCubit extends MockCubit<InboxState> implements InboxCubit {}

class MockFavoritesCubit extends MockCubit<FavoritesState>
    implements FavoritesCubit {}

class MockArchiveCubit extends MockCubit<ArchiveState>
    implements ArchiveCubit {}

class MockSourcesCubit extends MockCubit<SourcesState>
    implements SourcesCubit {}

class MockSummariesCubit extends MockCubit<SummariesState>
    implements SummariesCubit {}

class MockAppNavigator extends Mock implements AppNavigator {}

class FakeBuildContext extends Fake implements BuildContext {}

void main() {
  late MockInboxCubit inbox;
  late MockFavoritesCubit favorites;
  late MockArchiveCubit archive;
  late MockSourcesCubit sources;
  late MockSummariesCubit summaries;
  late MockAppNavigator navigator;
  late DesktopCommands commands;

  setUpAll(() => registerFallbackValue(FakeBuildContext()));

  setUp(() {
    inbox = MockInboxCubit();
    favorites = MockFavoritesCubit();
    archive = MockArchiveCubit();
    sources = MockSourcesCubit();
    summaries = MockSummariesCubit();
    navigator = MockAppNavigator();
    commands = DesktopCommands();

    when(() => inbox.state).thenReturn(const InboxLoading());
    when(() => favorites.state).thenReturn(const FavoritesLoading());
    when(() => archive.state).thenReturn(const ArchiveLoading());
    when(() => sources.state).thenReturn(const SourcesLoading());
    when(() => summaries.state).thenReturn(const SummariesLoading());
    when(() => inbox.syncAndReload()).thenAnswer(
      (_) async => const FeedSyncResult(synced: 0, failedSourceIds: []),
    );
  });

  tearDown(() => commands.dispose());

  GoRouter buildRouter() => GoRouter(
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AdaptiveShell(
          navigationShell: shell,
          desktopCommands: commands,
          navigator: navigator,
        ),
        branches: [
          for (final path in const [
            '/',
            '/favorites',
            '/archive',
            '/sources',
            '/summaries',
          ])
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: path,
                  builder: (_, __) => Text('lista $path'),
                  routes: [
                    if (path == '/')
                      GoRoute(
                        path: 'article/:id',
                        builder: (_, __) => const Text('detalle'),
                      ),
                  ],
                ),
              ],
            ),
        ],
      ),
    ],
  );

  Future<GoRouter> pumpShell(WidgetTester tester, {double width = 1200}) async {
    tester.view
      ..physicalSize = Size(width, 800)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = buildRouter();
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<InboxCubit>.value(value: inbox),
          BlocProvider<FavoritesCubit>.value(value: favorites),
          BlocProvider<ArchiveCubit>.value(value: archive),
          BlocProvider<SourcesCubit>.value(value: sources),
          BlocProvider<SummariesCubit>.value(value: summaries),
        ],
        child: MaterialApp.router(
          locale: testLocale,
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: testSupportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> send(WidgetTester tester, DesktopCommand command) async {
    commands.send(command);
    await tester.pumpAndSettle();
  }

  group('search', () {
    for (final path in const ['/', '/favorites', '/archive', '/sources']) {
      testWidgets('abre la búsqueda con foco en $path', (tester) async {
        final router = await pumpShell(tester);
        router.go(path);
        await tester.pumpAndSettle();
        expect(find.byType(TextField), findsNothing);

        await send(tester, DesktopCommand.search);

        expect(find.byType(TextField), findsOneWidget);
        final editable = tester.widget<EditableText>(find.byType(EditableText));
        expect(editable.focusNode.hasFocus, isTrue);
      });
    }

    testWidgets('no hace nada en Resúmenes, que no tiene búsqueda', (
      tester,
    ) async {
      final router = await pumpShell(tester);
      router.go('/summaries');
      await tester.pumpAndSettle();

      await send(tester, DesktopCommand.search);

      expect(find.byType(TextField), findsNothing);
    });

    testWidgets('con la búsqueda ya abierta la deja abierta y con foco', (
      tester,
    ) async {
      await pumpShell(tester);
      await send(tester, DesktopCommand.search);
      await tester.tap(find.byType(TextField));
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump();

      await send(tester, DesktopCommand.search);

      expect(find.byType(TextField), findsOneWidget);
      final editable = tester.widget<EditableText>(find.byType(EditableText));
      expect(editable.focusNode.hasFocus, isTrue);
    });

    testWidgets(
      'no hace nada en compact con un detalle abierto, sin AppBar del shell',
      (tester) async {
        final router = await pumpShell(tester, width: 600);
        router.go('/article/1');
        await tester.pumpAndSettle();
        expect(find.text('detalle'), findsOneWidget);

        await send(tester, DesktopCommand.search);
        expect(find.byType(TextField), findsNothing);

        // El comando ignorado no debe dejar la búsqueda abierta a escondidas:
        // al volver a la lista, el campo no aparece solo.
        router.go('/');
        await tester.pumpAndSettle();
        expect(find.byType(TextField), findsNothing);
      },
    );
  });

  group('sync', () {
    testWidgets(
      'dispara la sincronización del Inbox, como el pull-to-refresh',
      (tester) async {
        await pumpShell(tester);

        await send(tester, DesktopCommand.sync);

        verify(() => inbox.syncAndReload()).called(1);
      },
    );

    testWidgets('lo hace desde cualquier tab', (tester) async {
      final router = await pumpShell(tester);
      router.go('/summaries');
      await tester.pumpAndSettle();

      await send(tester, DesktopCommand.sync);

      verify(() => inbox.syncAndReload()).called(1);
    });

    testWidgets('sin red muestra el mismo aviso que el pull-to-refresh', (
      tester,
    ) async {
      when(() => inbox.syncAndReload()).thenAnswer(
        (_) async => const FeedSyncResult(
          synced: 0,
          failedSourceIds: [],
          isNetworkError: true,
        ),
      );
      await pumpShell(tester);

      await send(tester, DesktopCommand.sync);

      expect(find.byType(SnackBar), findsOneWidget);
    });
  });

  group('settings', () {
    testWidgets('navega a Ajustes con el navegador de la app', (tester) async {
      await pumpShell(tester);

      await send(tester, DesktopCommand.settings);

      verify(() => navigator.goToSettings(any())).called(1);
    });
  });

  testWidgets('deja de escuchar los comandos al destruirse el shell', (
    tester,
  ) async {
    await pumpShell(tester);
    await tester.pumpWidget(const SizedBox.shrink());

    commands.send(DesktopCommand.sync);
    await tester.pump();

    verifyNever(() => inbox.syncAndReload());
  });
}
