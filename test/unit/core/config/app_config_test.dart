import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:newsreader/core/config/app_config.dart';

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  group('platformName', () {
    test('es ios en iOS', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

      expect(AppConfig.platformName, 'ios');
    });

    test('es macos en macOS', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;

      expect(AppConfig.platformName, 'macos');
    });

    test('es android en Android', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;

      expect(AppConfig.platformName, 'android');
    });
  });

  group('revenueCatApiKey', () {
    test('es la llave de Apple en iOS', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

      expect(AppConfig.revenueCatApiKey, startsWith('appl_'));
    });

    test('es la misma llave de Apple en macOS (compra universal)', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      final iosKey = AppConfig.revenueCatApiKey;

      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;

      expect(AppConfig.revenueCatApiKey, isNotNull);
      expect(AppConfig.revenueCatApiKey, iosKey);
    });

    test('es null en Android, que no tiene compras', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;

      expect(AppConfig.revenueCatApiKey, isNull);
    });
  });

  group('manageSubscriptionsUrl', () {
    test('es la de Apple en iOS y macOS', () {
      for (final platform in [TargetPlatform.iOS, TargetPlatform.macOS]) {
        debugDefaultTargetPlatformOverride = platform;

        expect(
          AppConfig.manageSubscriptionsUrl,
          'https://apps.apple.com/account/subscriptions',
        );
      }
    });

    test('es la de Google Play en Android', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;

      expect(
        AppConfig.manageSubscriptionsUrl,
        'https://play.google.com/store/account/subscriptions',
      );
    });
  });
}
