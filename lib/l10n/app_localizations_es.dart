// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Reevo';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonToday => 'Hoy';

  @override
  String get commonYesterday => 'Ayer';

  @override
  String get inboxSyncingSources => 'Sincronizando fuentes...';

  @override
  String get inboxOfflineSyncMessage =>
      'Sin conexión. Los artículos descargados siguen disponibles.';

  @override
  String inboxSourcesFailedToSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fuentes no pudieron sincronizarse.',
      one: '1 fuente no pudo sincronizarse.',
    );
    return '$_temp0';
  }

  @override
  String get inboxOnboardingTitle => 'Bienvenido a Reevo';

  @override
  String get inboxOnboardingSubtitle =>
      'Tu espacio para leer tus fuentes fuera del email.';

  @override
  String get inboxOnboardingAddFirstSourceButton => 'Agrega tu primera fuente';

  @override
  String get inboxUpToDateTitle => 'Estás al día';

  @override
  String get inboxUpToDateSubtitle => 'Desliza para actualizar.';

  @override
  String get commonSelectArticleTitle => 'Selecciona un artículo';

  @override
  String get commonSelectArticleSubtitle =>
      'Elige un artículo de la lista para leerlo aquí.';

  @override
  String get readerRemoveFavoriteTooltip => 'Quitar de favoritos';

  @override
  String get readerAddFavoriteTooltip => 'Agregar a favoritos';

  @override
  String get readerOpenInBrowserTooltip => 'Ver en el navegador';

  @override
  String get readerTruncatedContentHint =>
      'Este feed no incluye el artículo completo. Toca aquí para leerlo en el sitio original.';

  @override
  String get articleSummaryButtonTooltip => 'Resumir artículo';

  @override
  String get articleSummarySheetTitle => 'Resumen';

  @override
  String get articleSummaryMentionsTitle => 'Menciones en este artículo';

  @override
  String articleSummaryRemainingToday(int count) {
    return 'Quedan $count hoy';
  }

  @override
  String articleSummaryLimitReachedTitle(int limit) {
    return 'Ya usaste tus $limit resúmenes de hoy';
  }

  @override
  String get articleSummaryLimitReachedSubtitle =>
      'Vuelven mañana a las 00:00.';

  @override
  String get articleSummaryFreeTierExhaustedTitle =>
      'Ya usaste tu resumen gratis de hoy';

  @override
  String get articleSummaryFreeTierExhaustedSubtitle =>
      'Obtén Premium para tener más resúmenes cada día.';

  @override
  String get articleSummaryFreeTierExhaustedButton => 'Obtener Premium';

  @override
  String get favoritesEmptyTitle => 'Sin favoritos aún';

  @override
  String get favoritesEmptySubtitle =>
      'Abre un artículo y toca la estrella para guardarlo aquí.';

  @override
  String get archiveEmptyTitle => 'Sin artículos leídos';

  @override
  String get archiveEmptySubtitle =>
      'Los artículos leídos y no leídos se archivarán automáticamente.';

  @override
  String get commonAdd => 'Agregar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonCopy => 'Copiar';

  @override
  String get sourcesAddSourceTooltip => 'Agregar fuente';

  @override
  String get sourcesEmptyTitle => 'Aún no tienes fuentes';

  @override
  String get sourcesEmptySubtitle =>
      'Agrega tu primera fuente para empezar a leer.';

  @override
  String get sourcesAddFirstSourceButton => 'Agrega mi primera fuente';

  @override
  String get sourcesEditNameMenuItem => 'Editar nombre';

  @override
  String sourcesAddedSnackbar(String name) {
    return '\"$name\" agregado.';
  }

  @override
  String get sourcesAddScreenTitle => 'Agregar fuente';

  @override
  String get sourcesAddInstructions =>
      'Pega el link del sitio (o la URL del feed RSS si la tienes).';

  @override
  String get sourcesFeedUrlLabel => 'URL del feed';

  @override
  String get sourcesSearchingHeuristics =>
      'Buscando en varios lugares posibles...';

  @override
  String get sourcesOtherWaysToAdd => 'Otras formas de agregar';

  @override
  String get sourcesImportOpmlTitle => 'Importar desde OPML';

  @override
  String get sourcesImportOpmlDescription =>
      'Trae tus suscripciones desde otro lector de feeds.';

  @override
  String get sourcesEmailGeneratedDialogTitle => 'Dirección generada';

  @override
  String get sourcesEmailGeneratedDialogBody =>
      'Suscribe el newsletter usando esta dirección. El primer correo puede tardar unos minutos en aparecer.';

  @override
  String get sourcesEmailCopiedSnackbar => 'Dirección copiada.';

  @override
  String get sourcesAlreadySubscribedButton => 'Ya me suscribí';

  @override
  String get sourcesGenerateEmailTitle => 'Generar dirección de email';

  @override
  String get sourcesGenerateEmailDescription =>
      'Para newsletters sin RSS: los correos se convierten en artículos.';

  @override
  String get sourcesGenerateEmailExpandedHint =>
      'Te damos una dirección única. Suscribe el newsletter con ella y cada correo que llegue aparecerá aquí.';

  @override
  String get sourceDetailEmptyTitle => 'Sin publicaciones';

  @override
  String get sourceDetailEmptySubtitle =>
      'Aún no hay artículos de esta fuente.';

  @override
  String get sourcesSelectSourceTitle => 'Selecciona una fuente';

  @override
  String get sourcesSelectSourceSubtitle =>
      'Elige una fuente de la lista para ver sus artículos.';

  @override
  String sourcesOpmlImportedOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fuentes importadas.',
      one: '1 fuente importada.',
    );
    return '$_temp0';
  }

  @override
  String sourcesOpmlImportedWithFailures(int imported, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported importadas',
      one: '1 importada',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed fallidas',
      one: '1 fallida',
    );
    return '$_temp0, $_temp1.';
  }

  @override
  String get sourcesImportOpmlScreenTitle => 'Importar OPML';

  @override
  String get sourcesValidatingFeeds => 'Validando feeds…';

  @override
  String get sourcesImportingSources => 'Importando fuentes…';

  @override
  String sourcesValidatingMoreFeeds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Validando $count feeds más…',
      one: 'Validando 1 feed más…',
    );
    return '$_temp0';
  }

  @override
  String get sourcesImportButton => 'Importar';

  @override
  String sourcesImportButtonWithCount(int count) {
    return 'Importar ($count)';
  }

  @override
  String get sourcesAlreadySubscribed => 'Ya suscrito';

  @override
  String get sourcesFeedValidationFailed => 'No se pudo validar el feed.';

  @override
  String get sourcesDeleteDialogTitle => 'Eliminar fuente';

  @override
  String sourcesDeleteDialogBody(String name) {
    return '¿Eliminar \"$name\"? También se eliminarán sus artículos no guardados como favoritos.';
  }

  @override
  String get sourcesEditNameDialogTitle => 'Editar nombre';

  @override
  String get sourcesEditNameFieldLabel => 'Nombre';

  @override
  String get summariesEmptyTitle => 'Sin resúmenes todavía';

  @override
  String get summariesEmptySubtitle =>
      'Aún no tienes resúmenes. Se creará uno automáticamente más adelante y aparecerá aquí.';

  @override
  String summaryDetailTitle(String date) {
    return 'Resumen del $date';
  }

  @override
  String summaryDetailArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artículos resumidos',
      one: '1 artículo resumido',
    );
    return '$_temp0';
  }

  @override
  String summaryDetailHeaderCount(int articles, int sources) {
    String _temp0 = intl.Intl.pluralLogic(
      articles,
      locale: localeName,
      other: '$articles artículos',
      one: '1 artículo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      sources,
      locale: localeName,
      other: '$sources fuentes',
      one: '1 fuente',
    );
    return '$_temp0 de $_temp1';
  }

  @override
  String summaryListArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artículos',
      one: '1 artículo',
    );
    return '$_temp0';
  }

  @override
  String get inboxSummaryCardTitle => 'Resumen de hoy';

  @override
  String get inboxSummaryCardCta => 'Leer';

  @override
  String get inboxSummaryCardOpen => 'Abierto';

  @override
  String get inboxSummaryCardDismiss => 'Descartar';

  @override
  String inboxSummaryCardCountOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artículos',
      one: '1 artículo',
    );
    return '$_temp0';
  }

  @override
  String inboxSummaryCardSources(int sources) {
    String _temp0 = intl.Intl.pluralLogic(
      sources,
      locale: localeName,
      other: '$sources fuentes',
      one: '1 fuente',
    );
    return '$_temp0';
  }

  @override
  String get summariesSelectArticleTitle => 'Selecciona un artículo';

  @override
  String get summariesSelectArticleSubtitle =>
      'Abre un artículo del resumen para leerlo aquí.';

  @override
  String get loginSubtitle => 'Inicia sesión para continuar';

  @override
  String get loginContinueWithGoogle => 'Continuar con Google';

  @override
  String get loginContinueWithApple => 'Continuar con Apple';

  @override
  String get loginContinueWithEmail => 'Continuar con correo';

  @override
  String get loginOrSeparator => 'o';

  @override
  String get loginEmailTitle => 'Inicia sesión con tu correo';

  @override
  String get loginEmailSubtitle =>
      'Te enviaremos un código de 6 dígitos a tu correo.';

  @override
  String get loginEmailFieldLabel => 'Correo electrónico';

  @override
  String get loginEmailLinkedAccountsHint =>
      '¿Entraste antes con Apple o Google? Usa ese mismo método para ver tus datos.';

  @override
  String get loginEmailLinkedAccountsHintAndroid =>
      '¿Entraste antes con Google? Usa ese mismo método para ver tus datos.';

  @override
  String get loginSendCode => 'Enviar código';

  @override
  String get loginCodeTitle => 'Ingresa el código';

  @override
  String loginCodeSubtitle(String email) {
    return 'Enviamos un código de 6 dígitos a $email. Vence en 10 minutos.';
  }

  @override
  String get loginCodeFieldLabel => 'Código de 6 dígitos';

  @override
  String get loginVerifyCode => 'Verificar';

  @override
  String get loginResendCode => 'Reenviar código';

  @override
  String loginResendCodeIn(int seconds) {
    return 'Reenviar código en ${seconds}s';
  }

  @override
  String get loginChangeEmail => 'Cambiar correo';

  @override
  String get accountDeleteDialogTitle => 'Eliminar cuenta';

  @override
  String get accountDeleteDialogBody =>
      'Esta acción es irreversible: se eliminarán tu cuenta y todos tus datos (fuentes, artículos, favoritos y resúmenes). No se puede deshacer.';

  @override
  String get navInbox => 'Inbox';

  @override
  String get navFavorites => 'Favoritos';

  @override
  String get navArchive => 'Leídos';

  @override
  String get navSources => 'Fuentes';

  @override
  String get navSummaries => 'Resúmenes';

  @override
  String get navSearchHintSources => 'Buscar por nombre o autor...';

  @override
  String get navSearchHintArticles => 'Buscar por título, fuente o autor...';

  @override
  String get navExportData => 'Exportar mis datos';

  @override
  String get navSignOut => 'Cerrar sesión';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get settingsScreenTitle => 'Ajustes';

  @override
  String get settingsAccountTierSectionTitle => 'Tu cuenta';

  @override
  String get settingsAccountTierFree => 'Free';

  @override
  String get settingsAccountTierPremium => 'Premium';

  @override
  String get settingsAccountTierUpgradeButton => 'Obtener Premium';

  @override
  String get settingsDataAndSessionSectionTitle => 'Datos y sesión';

  @override
  String get settingsSignOutUnsyncedTitle =>
      'Puedes tener cambios sin sincronizar';

  @override
  String get settingsSignOutUnsyncedBody =>
      'No pudimos sincronizar tus últimos cambios con el servidor. Si cierras sesión ahora, podrías perderlos.';

  @override
  String get settingsSignOutUnsyncedConfirm => 'Cerrar sesión de todos modos';

  @override
  String get settingsThemeSectionTitle => 'Apariencia';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String commonDaysAgoShort(int count) {
    return '${count}d';
  }

  @override
  String get commonNoSearchResults => 'Sin resultados';

  @override
  String get webViewOriginalArticle => 'Artículo original';

  @override
  String get errorNetwork => 'Sin conexión a internet';

  @override
  String get errorTimeout => 'La solicitud tardó demasiado';

  @override
  String get errorInvalidFeedUrl => 'No encontramos un feed válido en esta URL';

  @override
  String get errorInvalidOpmlFile => 'Este archivo no es un OPML válido';

  @override
  String get errorDuplicateSource => 'Ya estás suscrito a esta fuente';

  @override
  String get errorNotFound => 'No encontrado';

  @override
  String get errorFeedDiscoveryFailed =>
      'No pudimos detectar el feed automáticamente. Pega la URL exacta del feed RSS (por ejemplo, que termine en /feed o .xml).';

  @override
  String get errorNoActiveSession => 'Necesitas una sesión activa para esto';

  @override
  String get errorAccountDeletionFailed =>
      'No pudimos eliminar tu cuenta. Intenta de nuevo.';

  @override
  String get errorGoogleTokenMissing =>
      'Google no devolvió un token válido. Intenta de nuevo.';

  @override
  String get errorAppleTokenMissing =>
      'Apple no devolvió un token válido. Intenta de nuevo.';

  @override
  String get errorAuthProviderError =>
      'Algo salió mal al iniciar sesión. Intenta de nuevo.';

  @override
  String get errorEmptyUrl => 'Ingresa una URL válida';

  @override
  String get errorOpmlNoFeedsFound => 'No se encontraron feeds en este archivo';

  @override
  String get errorGenerationFailed => 'Algo salió mal. Intenta de nuevo.';

  @override
  String get errorAiUsageLimitReached =>
      'Alcanzaste el límite diario de uso de IA. Intenta de nuevo mañana.';

  @override
  String get errorContentBlocked =>
      'No pudimos generar el resumen de este artículo por las políticas de contenido del proveedor de IA.';

  @override
  String get errorSubscriptionRequired =>
      'Esto requiere una suscripción activa.';

  @override
  String get errorArticleTooLongToSummarize =>
      'Este artículo es demasiado largo para resumir automáticamente.';

  @override
  String get errorCloudSyncFailed =>
      'No pudimos sincronizar con el servidor. Intenta de nuevo.';

  @override
  String get errorSubscriptionOffersUnavailable =>
      'No pudimos cargar los planes de suscripción. Revisa tu conexión e intenta de nuevo.';

  @override
  String get errorPurchaseFailed =>
      'No se pudo completar la compra. Intenta de nuevo.';

  @override
  String get errorRestoreFailed =>
      'No pudimos restaurar tus compras. Intenta de nuevo.';

  @override
  String get errorInvalidEmailCode =>
      'El código no es válido o ya venció. Revísalo o pide uno nuevo.';

  @override
  String get errorTooManyAuthRequests =>
      'Hay demasiadas solicitudes en este momento. Intenta más tarde o entra con Google o Apple.';

  @override
  String get errorTooManyAuthRequestsAndroid =>
      'Hay demasiadas solicitudes en este momento. Intenta más tarde o entra con Google.';

  @override
  String get errorInvalidEmail => 'Ingresa un correo válido.';

  @override
  String get errorUnknown => 'Ocurrió un error inesperado';

  @override
  String get paywallTitle => 'Reevo Premium';

  @override
  String get paywallSubtitle =>
      'Tu resumen diario todos los días y hasta 25 resúmenes de artículos al día.';

  @override
  String get paywallPlanMonthly => 'Mensual';

  @override
  String get paywallPlanAnnual => 'Anual';

  @override
  String paywallPricePerMonth(String price) {
    return '$price / mes';
  }

  @override
  String paywallPricePerYear(String price) {
    return '$price / año';
  }

  @override
  String paywallFreeTrialBadge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días gratis',
      one: '1 día gratis',
    );
    return '$_temp0';
  }

  @override
  String paywallCtaStartTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Empezar prueba gratis de $days días',
      one: 'Empezar prueba gratis de 1 día',
    );
    return '$_temp0';
  }

  @override
  String get paywallCtaSubscribe => 'Suscribirme';

  @override
  String paywallLegalTrial(int days, String price) {
    return 'Después de tu prueba gratis de $days días, la suscripción se renueva automáticamente a $price al año, salvo que la canceles al menos 24 horas antes de que termine la prueba. El cobro se carga a tu cuenta de Apple ID.';
  }

  @override
  String paywallLegalTrialPlay(int days, String price) {
    return 'Después de tu prueba gratis de $days días, la suscripción se renueva automáticamente a $price al año, salvo que la canceles al menos 24 horas antes de que termine la prueba. El cobro se carga a tu cuenta de Google Play. Puedes cancelar cuando quieras en los ajustes de suscripciones de Google Play.';
  }

  @override
  String paywallLegalMonthly(String price) {
    return 'La suscripción se renueva automáticamente a $price al mes, salvo que la canceles al menos 24 horas antes de que termine el periodo actual. El cobro se carga a tu cuenta de Apple ID.';
  }

  @override
  String paywallLegalMonthlyPlay(String price) {
    return 'La suscripción se renueva automáticamente a $price al mes, salvo que la canceles antes de que termine el periodo actual. El cobro se carga a tu cuenta de Google Play. Puedes cancelar cuando quieras en los ajustes de suscripciones de Google Play.';
  }

  @override
  String paywallLegalAnnual(String price) {
    return 'La suscripción se renueva automáticamente a $price al año, salvo que la canceles al menos 24 horas antes de que termine el periodo actual. El cobro se carga a tu cuenta de Apple ID.';
  }

  @override
  String paywallLegalAnnualPlay(String price) {
    return 'La suscripción se renueva automáticamente a $price al año, salvo que la canceles antes de que termine el periodo actual. El cobro se carga a tu cuenta de Google Play. Puedes cancelar cuando quieras en los ajustes de suscripciones de Google Play.';
  }

  @override
  String get paywallTermsLink => 'Términos de servicio';

  @override
  String get paywallPrivacyLink => 'Política de privacidad';

  @override
  String get paywallRetry => 'Reintentar';

  @override
  String get commonRestorePurchases => 'Restaurar compras';

  @override
  String get commonRestoreNothingFound =>
      'No encontramos compras para restaurar.';

  @override
  String get commonRestoreSuccess => 'Compras restauradas.';

  @override
  String get commonManageSubscription => 'Administrar suscripción';

  @override
  String get accountDeleteSubscriptionNotice =>
      'Eliminar tu cuenta no cancela tu suscripción de Apple. Cancélala desde los ajustes de tu Apple ID para que no se te siga cobrando.';

  @override
  String get accountDeleteSubscriptionNoticePlay =>
      'Eliminar tu cuenta no cancela tu suscripción de Google Play. Cancélala desde los ajustes de suscripciones de Google Play para que no se te siga cobrando.';

  @override
  String get desktopMenuSettings => 'Ajustes…';

  @override
  String get desktopMenuEdit => 'Edición';

  @override
  String get desktopMenuUndo => 'Deshacer';

  @override
  String get desktopMenuRedo => 'Rehacer';

  @override
  String get desktopMenuCut => 'Cortar';

  @override
  String get desktopMenuCopy => 'Copiar';

  @override
  String get desktopMenuPaste => 'Pegar';

  @override
  String get desktopMenuSelectAll => 'Seleccionar todo';

  @override
  String get desktopMenuView => 'Ver';

  @override
  String get desktopMenuSync => 'Sincronizar';

  @override
  String get desktopMenuSearch => 'Buscar';

  @override
  String get desktopMenuWindow => 'Ventana';

  @override
  String get desktopMenuHelp => 'Ayuda';

  @override
  String get desktopMenuSupport => 'Soporte de Reevo';
}
