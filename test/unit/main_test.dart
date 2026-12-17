import 'dart:io' show SocketException;

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:newsreader/core/observability/telemetry_client.dart';
import 'package:newsreader/core/subscription/subscription_status_provider.dart';
import 'package:newsreader/main.dart';

class MockSubscriptionStatusProvider extends Mock
    implements SubscriptionStatusProvider {}

class MockTelemetryClient extends Mock implements TelemetryClient {}

void main() {
  late MockSubscriptionStatusProvider mockSubscriptionStatusProvider;
  late MockTelemetryClient mockTelemetryClient;

  setUp(() {
    mockSubscriptionStatusProvider = MockSubscriptionStatusProvider();
    mockTelemetryClient = MockTelemetryClient();

    when(
      () => mockSubscriptionStatusProvider.identify(any()),
    ).thenAnswer((_) async {});
    when(() => mockSubscriptionStatusProvider.reset()).thenAnswer((_) async {});
  });

  test(
    'al iniciar sesión, identifica al usuario ante el proveedor de suscripciones',
    () {
      handleAuthStateChange(
        true,
        'user-1',
        mockSubscriptionStatusProvider,
        mockTelemetryClient,
      );

      verify(() => mockSubscriptionStatusProvider.identify('user-1')).called(1);
      verifyNever(() => mockSubscriptionStatusProvider.reset());
    },
  );

  test(
    'al cerrar sesión, desvincula al usuario del proveedor de suscripciones',
    () {
      handleAuthStateChange(
        false,
        null,
        mockSubscriptionStatusProvider,
        mockTelemetryClient,
      );

      verify(() => mockSubscriptionStatusProvider.reset()).called(1);
      verifyNever(() => mockSubscriptionStatusProvider.identify(any()));
    },
  );

  test('al iniciar sesión, asocia el userId a observabilidad', () {
    handleAuthStateChange(
      true,
      'user-1',
      mockSubscriptionStatusProvider,
      mockTelemetryClient,
    );

    verify(() => mockTelemetryClient.setUserId('user-1')).called(1);
    verifyNever(() => mockTelemetryClient.setUserId(null));
  });

  test('al cerrar sesión, desasocia al usuario de observabilidad', () {
    handleAuthStateChange(
      false,
      null,
      mockSubscriptionStatusProvider,
      mockTelemetryClient,
    );

    verify(() => mockTelemetryClient.setUserId(null)).called(1);
  });

  group('handleAuthStateError', () {
    setUp(() {
      registerFallbackValue(StackTrace.empty);
    });

    test('ignora un fallo de red al refrescar la sesión', () {
      handleAuthStateError(
        AuthRetryableFetchException(message: 'offline'),
        StackTrace.current,
        mockTelemetryClient,
      );
      handleAuthStateError(
        const SocketException('offline'),
        StackTrace.current,
        mockTelemetryClient,
      );

      verifyNever(() => mockTelemetryClient.captureException(any(), any()));
    });

    test('reporta cualquier otro error', () {
      final error = StateError('inesperado');
      final stackTrace = StackTrace.current;

      handleAuthStateError(error, stackTrace, mockTelemetryClient);

      verify(
        () => mockTelemetryClient.captureException(error, stackTrace),
      ).called(1);
    });
  });
}
