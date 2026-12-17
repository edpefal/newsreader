import 'package:flutter/foundation.dart';

/// Selecciona el backend de Supabase contra el que corre la app, según el
/// dart-define `APP_ENV` (`dev` por defecto). Ver
/// `openspec/changes/split-dev-prod-backend-config/design.md`.
///
/// `dev` es el default seguro: un `flutter run` normal nunca pega a prod sin
/// que alguien lo pida explícitamente con `--dart-define=APP_ENV=prod`.
class AppConfig {
  AppConfig._();

  static const String _env = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'dev',
  );

  static const bool isProd = _env == 'prod';

  static const String _devSupabaseUrl =
      'https://xgwnxhpdcrghrtdbrmpn.supabase.co';
  static const String _devSupabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inhnd254aHBkY3JnaHJ0ZGJybXBuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODY0MDYwODAsImV4cCI6MjEwMTk4MjA4MH0.Jf2OQDF8epNC3sXDOJK7T-sdS_FjfHvDO4IkACmxbgU';

  static const String _prodSupabaseUrl =
      'https://avyaxzhdilhufyimrzzb.supabase.co';
  static const String _prodSupabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF2eWF4emhkaWxodWZ5aW1yenpiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM3OTE1MTMsImV4cCI6MjA5OTM2NzUxM30.LfgL2Arsth-br6qoAUzbAYhMFtiVCXnrnpoWU59Xzh0';

  static const String supabaseUrl = isProd ? _prodSupabaseUrl : _devSupabaseUrl;
  static const String supabaseAnonKey = isProd
      ? _prodSupabaseAnonKey
      : _devSupabaseAnonKey;

  static const String _devSentryDsn =
      'https://c2a2926296b11986795345a4b2c47cf6@o4511954552946688.ingest.us.sentry.io/4511954576474112';
  static const String _prodSentryDsn =
      'https://203966973282e74abe8b174b6ec6afe4@o4511954552946688.ingest.us.sentry.io/4511954576801792';

  static const String sentryDsn = isProd ? _prodSentryDsn : _devSentryDsn;

  // El plan free de PostHog solo permite 1 Project, así que dev y prod
  // comparten el mismo proyecto/API key (a diferencia de Supabase/Sentry).
  // Se distinguen entre sí por la super property `environment` que registra
  // `DefaultTelemetryClient.initPostHog` (ver openspec/changes/add-product-analytics).
  static const String postHogApiKey =
      'phc_uPfRbZA8WehSymjbD4wmBgs6ACVZXs8DiMEurY3CvqaN';

  /// Plataforma en la que corre la app (`ios`, `macos` o `android`). Es la
  /// única fuente de verdad para las condiciones por plataforma: se deriva de
  /// `defaultTargetPlatform` (y no de `dart:io`) para poder forzarla en tests
  /// con `debugDefaultTargetPlatformOverride`. Ver
  /// `openspec/changes/add-macos-support/design.md` (D5).
  static String get platformName => switch (defaultTargetPlatform) {
    TargetPlatform.iOS => 'ios',
    TargetPlatform.macOS => 'macos',
    TargetPlatform.android => 'android',
    TargetPlatform.fuchsia => 'fuchsia',
    TargetPlatform.linux => 'linux',
    TargetPlatform.windows => 'windows',
  };

  /// Llave pública de RevenueCat por plataforma (no es un secreto: viaja en el
  /// binario, igual que la publishable key de Supabase). Hay un solo proyecto
  /// de RevenueCat para dev y prod; sandbox vs producción lo decide la build.
  /// iOS y macOS comparten la misma llave: la app de Mac usa el mismo bundle ID
  /// que la de iOS (compra universal) y RevenueCat no pide configuración extra
  /// para ese caso (docs "Legacy Mac Apps"). `null` en las
  /// plataformas sin compras (hoy Android): el proveedor de suscripciones no
  /// configura el SDK y trata al usuario como sin suscripción.
  static String? get revenueCatApiKey => switch (defaultTargetPlatform) {
    TargetPlatform.iOS ||
    TargetPlatform.macOS => 'appl_YoQxhzewKPNbsMSTdVAJeICZmpo',
    _ => null,
  };

  /// Páginas legales estables (ver capability `web-legal-pages`): se muestran
  /// en el paywall y en la ficha de la app en App Store Connect.
  static const String termsUrl = 'https://getreevo.co/terms';
  static const String privacyUrl = 'https://getreevo.co/privacy';

  /// Página pública de soporte (capability `web-support-page`); la usa el menú
  /// Ayuda de la app de macOS.
  static const String supportUrl = 'https://getreevo.co/support';

  /// Página de la tienda donde el usuario gestiona o cancela sus
  /// suscripciones: Google Play en Android, Apple en iOS y macOS.
  static String get manageSubscriptionsUrl =>
      defaultTargetPlatform == TargetPlatform.android
      ? 'https://play.google.com/store/account/subscriptions'
      : 'https://apps.apple.com/account/subscriptions';

  /// `true` cuando la app corre en Android y las compras pasan por Google Play.
  static bool get isGooglePlay => platformName == 'android';
}
