import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

import 'package:newsreader/core/domain/entities/ai_usage_status.dart';
import 'package:newsreader/core/domain/entities/article.dart';
import 'package:newsreader/core/domain/repositories/ai_usage_repository.dart';
import 'package:newsreader/core/navigation/external_link_launcher.dart';
import 'package:newsreader/core/observability/telemetry_client.dart';
import 'package:newsreader/core/subscription/paywall_launcher.dart';
import 'package:newsreader/core/subscription/subscription_status_provider.dart';
import 'package:newsreader/features/article_summary/domain/usecases/generate_article_summary.dart';
import 'package:newsreader/features/article_summary/presentation/cubit/article_summary_cubit.dart';
import 'package:newsreader/features/inbox/domain/usecases/mark_article_as_read.dart';
import 'package:newsreader/features/reader/domain/usecases/toggle_favorite.dart';
import 'package:newsreader/features/reader/presentation/screens/reader_screen.dart';

import '../../../support/pump_localized_app.dart';

class MockMarkArticleAsRead extends Mock implements MarkArticleAsRead {}

class MockToggleFavorite extends Mock implements ToggleFavorite {}

class MockSubscriptionStatusProvider extends Mock
    implements SubscriptionStatusProvider {}

class MockExternalLinkLauncher extends Mock implements ExternalLinkLauncher {}

class MockPaywallLauncher extends Mock implements PaywallLauncher {}

class FakeBuildContext extends Fake implements BuildContext {}

class MockGenerateArticleSummary extends Mock
    implements GenerateArticleSummary {}

class MockAiUsageRepository extends Mock implements AiUsageRepository {}

class MockTelemetryClient extends Mock implements TelemetryClient {}

AiUsageRepository _fakeAiUsageRepository() {
  final mock = MockAiUsageRepository();
  when(() => mock.getStatus()).thenAnswer(
    (_) async => const AiUsageStatus(summariesUsedToday: 0, dailyLimit: 25),
  );
  return mock;
}

Widget _buildSubject(
  Article article,
  MarkArticleAsRead markAsRead,
  ToggleFavorite toggleFavorite, {
  SubscriptionStatusProvider? subscriptionStatusProvider,
  PaywallLauncher? paywallLauncher,
  AiUsageRepository? aiUsageRepository,
}) {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/article/:id',
        builder: (_, __) => ReaderScreen(
          article: article,
          markAsRead: markAsRead,
          toggleFavorite: toggleFavorite,
          subscriptionStatusProvider:
              subscriptionStatusProvider ?? MockSubscriptionStatusProvider(),
          paywallLauncher: paywallLauncher ?? MockPaywallLauncher(),
          aiUsageRepository: aiUsageRepository ?? _fakeAiUsageRepository(),
          createArticleSummaryCubit: () => ArticleSummaryCubit(
            MockGenerateArticleSummary(),
            _fakeAiUsageRepository(),
            MockTelemetryClient(),
          ),
          externalLinkLauncher: MockExternalLinkLauncher(),
        ),
        routes: [
          GoRoute(
            path: 'web',
            builder: (_, __) => const Scaffold(body: Text('WebView')),
          ),
        ],
      ),
    ],
    initialLocation: '/article/${article.id}',
  );
  return MaterialApp.router(
    locale: testLocale,
    localizationsDelegates: testLocalizationsDelegates,
    supportedLocales: testSupportedLocales,
    routerConfig: router,
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeBuildContext());
    registerFallbackValue(PaywallTrigger.settings);
  });

  late MockMarkArticleAsRead mockMarkAsRead;
  late MockToggleFavorite mockToggleFavorite;

  // Contenido de 500+ caracteres a propósito: representa un artículo
  // completo, no truncado, para que los tests que usan este fixture no
  // disparen el aviso de contenido truncado (ver FeedContentChecker).
  final tArticle = Article(
    id: 'a1',
    sourceId: 's1',
    sourceName: 'Newsletter A',
    title: 'Un artículo interesante',
    author: 'Juan Pérez',
    contentHtml: '<p>${'Contenido completo del artículo. ' * 20}</p>',
    excerpt: 'Este es el resumen.',
    publishedAt: DateTime(2024, 3, 15),
    articleUrl: 'https://example.com/article',
  );

  final tArticleFavorito = Article(
    id: 'a1',
    sourceId: 's1',
    sourceName: 'Newsletter A',
    title: 'Un artículo interesante',
    publishedAt: DateTime(2024, 3, 15),
    articleUrl: 'https://example.com/article',
    isFavorite: true,
  );

  setUp(() {
    mockMarkAsRead = MockMarkArticleAsRead();
    mockToggleFavorite = MockToggleFavorite();
    when(() => mockMarkAsRead.execute(any())).thenAnswer((_) async {});
    when(() => mockToggleFavorite.execute(any())).thenAnswer((_) async {});
  });

  group('ReaderScreen', () {
    testWidgets('muestra el nombre de la fuente en el AppBar', (tester) async {
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );

      expect(find.text('Newsletter A'), findsOneWidget);
    });

    testWidgets(
      'limita el ancho del cuerpo del artículo a ~680pt cuando hay más espacio disponible',
      (tester) async {
        tester.view.physicalSize = const Size(1200, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
        );

        final headerBox = tester.widget<ConstrainedBox>(
          find
              .byWidgetPredicate(
                (widget) =>
                    widget is ConstrainedBox &&
                    widget.constraints.maxWidth == kReaderMaxContentWidth,
              )
              .first,
        );
        expect(headerBox.constraints.maxWidth, kReaderMaxContentWidth);
        final renderedSize = tester.getSize(
          find
              .byWidgetPredicate(
                (widget) =>
                    widget is ConstrainedBox &&
                    widget.constraints.maxWidth == kReaderMaxContentWidth,
              )
              .first,
        );
        expect(renderedSize.width, lessThanOrEqualTo(kReaderMaxContentWidth));
      },
    );

    testWidgets(
      'ocupa todo el ancho disponible cuando la pantalla es más angosta que el máximo',
      (tester) async {
        tester.view.physicalSize = const Size(400, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
        );

        final renderedSize = tester.getSize(
          find
              .byWidgetPredicate(
                (widget) =>
                    widget is ConstrainedBox &&
                    widget.constraints.maxWidth == kReaderMaxContentWidth,
              )
              .first,
        );
        // 400 de ancho de pantalla - 20*2 de padding del scroll view.
        expect(renderedSize.width, 360);
      },
    );

    testWidgets('muestra el título del artículo', (tester) async {
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );

      expect(find.text('Un artículo interesante'), findsOneWidget);
    });

    group('texto seleccionable', () {
      // El override debe restaurarse dentro del propio test: el framework
      // verifica las variables de `foundation` antes de correr los tearDown.
      Future<void> pumpOn(WidgetTester tester, TargetPlatform platform) async {
        debugDefaultTargetPlatformOverride = platform;
        try {
          await tester.pumpWidget(
            _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
          );
          await tester.pump();
        } finally {
          debugDefaultTargetPlatformOverride = null;
        }
      }

      testWidgets('en macOS el cuerpo del lector es seleccionable', (
        tester,
      ) async {
        await pumpOn(tester, TargetPlatform.macOS);

        expect(find.byType(SelectionArea), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(SelectionArea),
            matching: find.byType(HtmlWidget),
          ),
          findsOneWidget,
        );
      });

      for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
        testWidgets('en $platform el lector no cambia su comportamiento', (
          tester,
        ) async {
          await pumpOn(tester, platform);

          expect(find.byType(SelectionArea), findsNothing);
        });
      }
    });

    testWidgets('muestra el autor y la fecha', (tester) async {
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );

      expect(find.textContaining('Juan Pérez'), findsOneWidget);
      expect(find.textContaining('15 mar 2024'), findsOneWidget);
    });

    testWidgets('muestra HtmlWidget cuando hay contentHtml', (tester) async {
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );
      await tester.pump();

      expect(find.byType(HtmlWidget), findsOneWidget);
    });

    testWidgets(
      'muestra excerpt y el aviso de contenido truncado cuando contentHtml es nulo',
      (tester) async {
        final articleSinHtml = Article(
          id: 'a2',
          sourceId: 's1',
          sourceName: 'Newsletter A',
          title: 'Sin HTML',
          excerpt: 'Solo el resumen.',
          publishedAt: DateTime(2024, 3, 15),
          articleUrl: 'https://example.com/article',
        );

        await tester.pumpWidget(
          _buildSubject(articleSinHtml, mockMarkAsRead, mockToggleFavorite),
        );

        expect(find.text('Solo el resumen.'), findsOneWidget);
        expect(find.byType(HtmlWidget), findsNothing);
        expect(
          find.textContaining('Este feed no incluye el artículo completo'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'muestra el aviso de contenido truncado cuando no hay contentHtml ni excerpt',
      (tester) async {
        final articleMinimal = Article(
          id: 'a3',
          sourceId: 's1',
          sourceName: 'Newsletter A',
          title: 'Sin contenido',
          publishedAt: DateTime(2024, 3, 15),
          articleUrl: 'https://example.com/article',
        );

        await tester.pumpWidget(
          _buildSubject(articleMinimal, mockMarkAsRead, mockToggleFavorite),
        );

        expect(find.byType(HtmlWidget), findsNothing);
        expect(
          find.textContaining('Este feed no incluye el artículo completo'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'muestra el aviso cuando contentHtml está por debajo del umbral de truncamiento',
      (tester) async {
        final articleCorto = Article(
          id: 'a4',
          sourceId: 's1',
          sourceName: 'Newsletter A',
          title: 'Contenido corto',
          contentHtml: '<p>Un teaser breve antes del paywall.</p>',
          publishedAt: DateTime(2024, 3, 15),
          articleUrl: 'https://example.com/article',
        );

        await tester.pumpWidget(
          _buildSubject(articleCorto, mockMarkAsRead, mockToggleFavorite),
        );
        await tester.pump();

        expect(find.byType(HtmlWidget), findsOneWidget);
        expect(
          find.textContaining('Este feed no incluye el artículo completo'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'no muestra el aviso cuando contentHtml tiene 500+ caracteres',
      (tester) async {
        await tester.pumpWidget(
          _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
        );
        await tester.pump();

        expect(
          find.textContaining('Este feed no incluye el artículo completo'),
          findsNothing,
        );
      },
    );

    testWidgets('tocar el aviso de contenido truncado navega al WebView', (
      tester,
    ) async {
      final articleMinimal = Article(
        id: 'a3',
        sourceId: 's1',
        sourceName: 'Newsletter A',
        title: 'Sin contenido',
        publishedAt: DateTime(2024, 3, 15),
        articleUrl: 'https://example.com/article',
      );

      await tester.pumpWidget(
        _buildSubject(articleMinimal, mockMarkAsRead, mockToggleFavorite),
      );
      await tester.tap(
        find.textContaining('Este feed no incluye el artículo completo'),
      );
      await tester.pumpAndSettle();

      expect(find.text('WebView'), findsOneWidget);
    });

    testWidgets('llama a markAsRead con el id del artículo al abrir', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );
      await tester.pump();

      verify(() => mockMarkAsRead.execute('a1')).called(1);
    });

    testWidgets('muestra botón Ver en navegador en el AppBar', (tester) async {
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );

      expect(find.widgetWithIcon(IconButton, Icons.public), findsOneWidget);
    });

    testWidgets('botón Ver en navegador navega al WebView', (tester) async {
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );
      await tester.tap(find.widgetWithIcon(IconButton, Icons.public));
      await tester.pumpAndSettle();

      expect(find.text('WebView'), findsOneWidget);
    });

    testWidgets('muestra botón de resumen en el AppBar', (tester) async {
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );

      expect(
        find.widgetWithIcon(IconButton, Icons.auto_awesome_outlined),
        findsOneWidget,
      );
    });

    testWidgets(
      'sin suscripción y con cupo gratis, tap en resumen abre el sheet '
      'sin mostrar el paywall',
      (tester) async {
        final mockSubscriptionStatusProvider = MockSubscriptionStatusProvider();
        final mockPaywallLauncher = MockPaywallLauncher();
        when(
          () => mockSubscriptionStatusProvider.isSubscribed,
        ).thenReturn(false);
        final mockAiUsageRepository = MockAiUsageRepository();
        when(() => mockAiUsageRepository.getStatus()).thenAnswer(
          (_) async =>
              const AiUsageStatus(summariesUsedToday: 0, dailyLimit: 2),
        );

        await tester.pumpWidget(
          _buildSubject(
            tArticle,
            mockMarkAsRead,
            mockToggleFavorite,
            subscriptionStatusProvider: mockSubscriptionStatusProvider,
            paywallLauncher: mockPaywallLauncher,
            aiUsageRepository: mockAiUsageRepository,
          ),
        );
        await tester.tap(
          find.widgetWithIcon(IconButton, Icons.auto_awesome_outlined),
        );
        await tester.pumpAndSettle();

        verify(() => mockAiUsageRepository.getStatus()).called(1);
        verifyNever(
          () => mockPaywallLauncher.show(any(), trigger: any(named: 'trigger')),
        );
        expect(find.byType(BottomSheet), findsOneWidget);
      },
    );

    testWidgets(
      'sin suscripción y sin cupo gratis, tap en resumen abre el sheet '
      'con el estado de cupo agotado, sin mostrar el paywall automático',
      (tester) async {
        final mockSubscriptionStatusProvider = MockSubscriptionStatusProvider();
        final mockPaywallLauncher = MockPaywallLauncher();
        when(
          () => mockSubscriptionStatusProvider.isSubscribed,
        ).thenReturn(false);
        final mockAiUsageRepository = MockAiUsageRepository();
        when(() => mockAiUsageRepository.getStatus()).thenAnswer(
          (_) async =>
              const AiUsageStatus(summariesUsedToday: 2, dailyLimit: 2),
        );

        await tester.pumpWidget(
          _buildSubject(
            tArticle,
            mockMarkAsRead,
            mockToggleFavorite,
            subscriptionStatusProvider: mockSubscriptionStatusProvider,
            paywallLauncher: mockPaywallLauncher,
            aiUsageRepository: mockAiUsageRepository,
          ),
        );
        await tester.tap(
          find.widgetWithIcon(IconButton, Icons.auto_awesome_outlined),
        );
        await tester.pumpAndSettle();

        verifyNever(
          () => mockPaywallLauncher.show(any(), trigger: any(named: 'trigger')),
        );
        expect(find.byType(BottomSheet), findsOneWidget);
        expect(find.text('Ya usaste tu resumen gratis de hoy'), findsOneWidget);
      },
    );

    testWidgets(
      'con suscripción activa, tap en resumen abre el sheet directo sin '
      'consultar el cupo gratis',
      (tester) async {
        final mockSubscriptionStatusProvider = MockSubscriptionStatusProvider();
        final mockPaywallLauncher = MockPaywallLauncher();
        when(
          () => mockSubscriptionStatusProvider.isSubscribed,
        ).thenReturn(true);
        final mockAiUsageRepository = MockAiUsageRepository();

        await tester.pumpWidget(
          _buildSubject(
            tArticle,
            mockMarkAsRead,
            mockToggleFavorite,
            subscriptionStatusProvider: mockSubscriptionStatusProvider,
            paywallLauncher: mockPaywallLauncher,
            aiUsageRepository: mockAiUsageRepository,
          ),
        );
        await tester.tap(
          find.widgetWithIcon(IconButton, Icons.auto_awesome_outlined),
        );
        await tester.pumpAndSettle();

        verifyNever(() => mockAiUsageRepository.getStatus());
        expect(find.byType(BottomSheet), findsOneWidget);
      },
    );

    // --- US-13/14: Favoritos ---

    testWidgets('muestra star_outline cuando el artículo no es favorito', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );

      expect(find.byIcon(Icons.star_outline), findsOneWidget);
      expect(find.byIcon(Icons.star), findsNothing);
    });

    testWidgets('muestra star cuando el artículo ya es favorito', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildSubject(tArticleFavorito, mockMarkAsRead, mockToggleFavorite),
      );

      expect(find.byIcon(Icons.star), findsOneWidget);
      expect(find.byIcon(Icons.star_outline), findsNothing);
    });

    testWidgets('tap en star_outline llama toggleFavorite y muestra star', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );

      await tester.tap(find.byIcon(Icons.star_outline));
      await tester.pumpAndSettle();

      verify(() => mockToggleFavorite.execute('a1')).called(1);
      expect(find.byIcon(Icons.star), findsOneWidget);
      expect(find.byIcon(Icons.star_outline), findsNothing);
    });

    testWidgets('tap en star llama toggleFavorite y vuelve a star_outline', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildSubject(tArticleFavorito, mockMarkAsRead, mockToggleFavorite),
      );

      await tester.tap(find.byIcon(Icons.star));
      await tester.pumpAndSettle();

      verify(() => mockToggleFavorite.execute('a1')).called(1);
      expect(find.byIcon(Icons.star_outline), findsOneWidget);
    });

    // --- Indicador de progreso de scroll (reader-scroll-indicator) ---

    testWidgets(
      'la barra de progreso aparece cuando el contenido pasa a exceder '
      'el viewport sin que el usuario haga scroll',
      (tester) async {
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        // Viewport alto: el contenido cabe completo, la barra no se muestra.
        tester.view.physicalSize = const Size(400, 20000);
        await tester.pumpWidget(
          _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
        );
        await tester.pumpAndSettle();

        expect(
          find.byWidgetPredicate(
            (widget) => widget is Positioned && widget.width == 4,
          ),
          findsNothing,
        );

        // El viewport se achica (equivalente, para el `Scrollable`, a que el
        // contenido crezca): dispara `ScrollMetricsNotification` sin que el
        // test haga ningún scroll manual.
        tester.view.physicalSize = const Size(400, 400);
        await tester.pumpAndSettle();

        expect(
          find.byWidgetPredicate(
            (widget) => widget is Positioned && widget.width == 4,
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets('la barra de progreso desaparece cuando el contenido deja de '
        'exceder el viewport', (tester) async {
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // Viewport chico: el contenido excede la pantalla, la barra se
      // muestra.
      tester.view.physicalSize = const Size(400, 400);
      await tester.pumpWidget(
        _buildSubject(tArticle, mockMarkAsRead, mockToggleFavorite),
      );
      await tester.pumpAndSettle();

      expect(
        find.byWidgetPredicate(
          (widget) => widget is Positioned && widget.width == 4,
        ),
        findsOneWidget,
      );

      // El viewport crece hasta que el contenido ya cabe completo, sin
      // ningún scroll manual del test.
      tester.view.physicalSize = const Size(400, 20000);
      await tester.pumpAndSettle();

      expect(
        find.byWidgetPredicate(
          (widget) => widget is Positioned && widget.width == 4,
        ),
        findsNothing,
      );
    });
  });
}
