// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Reevo';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonEdit => 'Modifier';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonToday => 'Aujourd\'hui';

  @override
  String get commonYesterday => 'Hier';

  @override
  String get inboxSyncingSources => 'Synchronisation des sources...';

  @override
  String get inboxOfflineSyncMessage =>
      'Tu es hors ligne. Les articles téléchargés restent disponibles.';

  @override
  String inboxSourcesFailedToSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sources n\'ont pas pu être synchronisées.',
      one: '1 source n\'a pas pu être synchronisée.',
    );
    return '$_temp0';
  }

  @override
  String get inboxOnboardingTitle => 'Bienvenue sur Reevo';

  @override
  String get inboxOnboardingSubtitle =>
      'Ton espace pour lire tes sources en dehors de l\'e-mail.';

  @override
  String get inboxOnboardingAddFirstSourceButton => 'Ajoute ta première source';

  @override
  String get inboxUpToDateTitle => 'Tu es à jour';

  @override
  String get inboxUpToDateSubtitle => 'Tire pour actualiser.';

  @override
  String get commonSelectArticleTitle => 'Sélectionne un article';

  @override
  String get commonSelectArticleSubtitle =>
      'Choisis un article dans la liste pour le lire ici.';

  @override
  String get readerRemoveFavoriteTooltip => 'Retirer des favoris';

  @override
  String get readerAddFavoriteTooltip => 'Ajouter aux favoris';

  @override
  String get readerOpenInBrowserTooltip => 'Voir dans le navigateur';

  @override
  String get readerTruncatedContentHint =>
      'Ce flux n\'inclut pas l\'article complet. Touche ici pour le lire sur le site d\'origine.';

  @override
  String get articleSummaryButtonTooltip => 'Résumer l\'article';

  @override
  String get articleSummarySheetTitle => 'Résumé';

  @override
  String get articleSummaryMentionsTitle => 'Mentionné dans cet article';

  @override
  String articleSummaryRemainingToday(int count) {
    return 'Il en reste $count aujourd\'hui';
  }

  @override
  String articleSummaryLimitReachedTitle(int limit) {
    return 'Tu as utilisé tes $limit résumés du jour';
  }

  @override
  String get articleSummaryLimitReachedSubtitle =>
      'Ils reviennent demain à 00h00.';

  @override
  String get articleSummaryFreeTierExhaustedTitle =>
      'Tu as utilisé ton résumé gratuit du jour';

  @override
  String get articleSummaryFreeTierExhaustedSubtitle =>
      'Passe à Premium pour plus de résumés chaque jour.';

  @override
  String get articleSummaryFreeTierExhaustedButton => 'Passer à Premium';

  @override
  String get favoritesEmptyTitle => 'Aucun favori pour l\'instant';

  @override
  String get favoritesEmptySubtitle =>
      'Ouvre un article et touche l\'étoile pour l\'enregistrer ici.';

  @override
  String get archiveEmptyTitle => 'Aucun article lu';

  @override
  String get archiveEmptySubtitle =>
      'Les articles lus et non lus seront archivés automatiquement.';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonCopy => 'Copier';

  @override
  String get sourcesAddSourceTooltip => 'Ajouter une source';

  @override
  String get sourcesEmptyTitle => 'Tu n\'as pas encore de source';

  @override
  String get sourcesEmptySubtitle =>
      'Ajoute ta première source pour commencer à lire.';

  @override
  String get sourcesAddFirstSourceButton => 'Ajoute ma première source';

  @override
  String get sourcesEditNameMenuItem => 'Modifier le nom';

  @override
  String sourcesAddedSnackbar(String name) {
    return '\"$name\" ajouté.';
  }

  @override
  String get sourcesAddScreenTitle => 'Ajouter une source';

  @override
  String get sourcesAddInstructions =>
      'Colle le lien du site (ou l\'URL du flux RSS si tu l\'as).';

  @override
  String get sourcesFeedUrlLabel => 'URL du flux';

  @override
  String get sourcesSearchingHeuristics =>
      'Recherche à plusieurs endroits possibles...';

  @override
  String get sourcesOtherWaysToAdd => 'Autres façons d\'ajouter';

  @override
  String get sourcesImportOpmlTitle => 'Importer depuis OPML';

  @override
  String get sourcesImportOpmlDescription =>
      'Récupère tes abonnements depuis un autre lecteur de flux.';

  @override
  String get sourcesEmailGeneratedDialogTitle => 'Adresse générée';

  @override
  String get sourcesEmailGeneratedDialogBody =>
      'Abonne-toi à la newsletter avec cette adresse. Le premier e-mail peut prendre quelques minutes pour arriver.';

  @override
  String get sourcesEmailCopiedSnackbar => 'Adresse copiée.';

  @override
  String get sourcesAlreadySubscribedButton => 'Je suis déjà abonné';

  @override
  String get sourcesGenerateEmailTitle => 'Générer une adresse e-mail';

  @override
  String get sourcesGenerateEmailDescription =>
      'Pour les newsletters sans RSS : les e-mails deviennent des articles.';

  @override
  String get sourcesGenerateEmailExpandedHint =>
      'On te donne une adresse unique. Abonne la newsletter avec elle et chaque e-mail qui arrive apparaîtra ici.';

  @override
  String get sourceDetailEmptyTitle => 'Aucune publication';

  @override
  String get sourceDetailEmptySubtitle =>
      'Il n\'y a pas encore d\'articles de cette source.';

  @override
  String get sourcesSelectSourceTitle => 'Sélectionne une source';

  @override
  String get sourcesSelectSourceSubtitle =>
      'Choisis une source dans la liste pour voir ses articles.';

  @override
  String sourcesOpmlImportedOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sources importées.',
      one: '1 source importée.',
    );
    return '$_temp0';
  }

  @override
  String sourcesOpmlImportedWithFailures(int imported, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported importées',
      one: '1 importée',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed échouées',
      one: '1 échouée',
    );
    return '$_temp0, $_temp1.';
  }

  @override
  String get sourcesImportOpmlScreenTitle => 'Importer OPML';

  @override
  String get sourcesValidatingFeeds => 'Validation des flux…';

  @override
  String get sourcesImportingSources => 'Importation des sources…';

  @override
  String sourcesValidatingMoreFeeds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Validation de $count flux supplémentaires…',
      one: 'Validation d\'1 flux supplémentaire…',
    );
    return '$_temp0';
  }

  @override
  String get sourcesImportButton => 'Importer';

  @override
  String sourcesImportButtonWithCount(int count) {
    return 'Importer ($count)';
  }

  @override
  String get sourcesAlreadySubscribed => 'Déjà abonné';

  @override
  String get sourcesFeedValidationFailed => 'Impossible de valider le flux.';

  @override
  String get sourcesDeleteDialogTitle => 'Supprimer la source';

  @override
  String sourcesDeleteDialogBody(String name) {
    return 'Supprimer \"$name\" ? Ses articles qui ne sont pas enregistrés comme favoris seront aussi supprimés.';
  }

  @override
  String get sourcesEditNameDialogTitle => 'Modifier le nom';

  @override
  String get sourcesEditNameFieldLabel => 'Nom';

  @override
  String get summariesEmptyTitle => 'Aucun résumé pour l\'instant';

  @override
  String get summariesEmptySubtitle =>
      'Tu n\'as pas encore de résumé. Un nouveau sera créé automatiquement plus tard et apparaîtra ici.';

  @override
  String summaryDetailTitle(String date) {
    return 'Résumé du $date';
  }

  @override
  String summaryDetailArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles résumés',
      one: '1 article résumé',
    );
    return '$_temp0';
  }

  @override
  String summaryDetailHeaderCount(int articles, int sources) {
    String _temp0 = intl.Intl.pluralLogic(
      articles,
      locale: localeName,
      other: '$articles articles',
      one: '1 article',
    );
    String _temp1 = intl.Intl.pluralLogic(
      sources,
      locale: localeName,
      other: '$sources sources',
      one: '1 source',
    );
    return '$_temp0 de $_temp1';
  }

  @override
  String summaryListArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
    );
    return '$_temp0';
  }

  @override
  String get inboxSummaryCardTitle => 'Résumé du jour';

  @override
  String get inboxSummaryCardCta => 'Lire';

  @override
  String get inboxSummaryCardOpen => 'Ouvert';

  @override
  String get inboxSummaryCardDismiss => 'Ignorer';

  @override
  String inboxSummaryCardCountOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
    );
    return '$_temp0';
  }

  @override
  String inboxSummaryCardSources(int sources) {
    String _temp0 = intl.Intl.pluralLogic(
      sources,
      locale: localeName,
      other: '$sources sources',
      one: '1 source',
    );
    return '$_temp0';
  }

  @override
  String get summariesSelectArticleTitle => 'Sélectionne un article';

  @override
  String get summariesSelectArticleSubtitle =>
      'Ouvre un article du résumé pour le lire ici.';

  @override
  String get loginSubtitle => 'Connecte-toi pour continuer';

  @override
  String get loginContinueWithGoogle => 'Continuer avec Google';

  @override
  String get loginContinueWithApple => 'Continuer avec Apple';

  @override
  String get loginContinueWithEmail => 'Continuer avec l\'e-mail';

  @override
  String get loginOrSeparator => 'ou';

  @override
  String get loginEmailTitle => 'Connecte-toi avec ton e-mail';

  @override
  String get loginEmailSubtitle =>
      'On t\'enverra un code à 6 chiffres par e-mail.';

  @override
  String get loginEmailFieldLabel => 'E-mail';

  @override
  String get loginEmailLinkedAccountsHint =>
      'Tu t\'es déjà connecté avec Apple ou Google ? Utilise la même méthode pour retrouver tes données.';

  @override
  String get loginEmailLinkedAccountsHintAndroid =>
      'Tu t\'es déjà connecté avec Google ? Utilise la même méthode pour retrouver tes données.';

  @override
  String get loginSendCode => 'Envoyer le code';

  @override
  String get loginCodeTitle => 'Saisis le code';

  @override
  String loginCodeSubtitle(String email) {
    return 'On a envoyé un code à 6 chiffres à $email. Il expire dans 10 minutes.';
  }

  @override
  String get loginCodeFieldLabel => 'Code à 6 chiffres';

  @override
  String get loginVerifyCode => 'Vérifier';

  @override
  String get loginResendCode => 'Renvoyer le code';

  @override
  String loginResendCodeIn(int seconds) {
    return 'Renvoyer le code dans ${seconds}s';
  }

  @override
  String get loginChangeEmail => 'Changer d\'e-mail';

  @override
  String get accountDeleteDialogTitle => 'Supprimer le compte';

  @override
  String get accountDeleteDialogBody =>
      'Cette action est irréversible : ton compte et toutes tes données (sources, articles, favoris et résumés) seront supprimés. Cette action ne peut pas être annulée.';

  @override
  String get navInbox => 'Inbox';

  @override
  String get navFavorites => 'Favoris';

  @override
  String get navArchive => 'Lus';

  @override
  String get navSources => 'Sources';

  @override
  String get navSummaries => 'Résumés';

  @override
  String get navSearchHintSources => 'Rechercher par nom ou auteur...';

  @override
  String get navSearchHintArticles =>
      'Rechercher par titre, source ou auteur...';

  @override
  String get navExportData => 'Exporter mes données';

  @override
  String get navSignOut => 'Se déconnecter';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get settingsScreenTitle => 'Paramètres';

  @override
  String get settingsAccountTierSectionTitle => 'Votre compte';

  @override
  String get settingsAccountTierFree => 'Free';

  @override
  String get settingsAccountTierPremium => 'Premium';

  @override
  String get settingsAccountTierUpgradeButton => 'Passer à Premium';

  @override
  String get settingsDataAndSessionSectionTitle => 'Données et session';

  @override
  String get settingsSignOutUnsyncedTitle =>
      'Tu as peut-être des changements non synchronisés';

  @override
  String get settingsSignOutUnsyncedBody =>
      'Nous n\'avons pas pu synchroniser tes derniers changements avec le serveur. Si tu te déconnectes maintenant, tu pourrais les perdre.';

  @override
  String get settingsSignOutUnsyncedConfirm => 'Se déconnecter quand même';

  @override
  String get settingsThemeSectionTitle => 'Apparence';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String commonDaysAgoShort(int count) {
    return '$count j';
  }

  @override
  String get commonNoSearchResults => 'Aucun résultat';

  @override
  String get webViewOriginalArticle => 'Article original';

  @override
  String get errorNetwork => 'Pas de connexion internet';

  @override
  String get errorTimeout => 'La requête a pris trop de temps';

  @override
  String get errorInvalidFeedUrl =>
      'Nous n\'avons pas trouvé de flux valide à cette URL';

  @override
  String get errorInvalidOpmlFile =>
      'Ce fichier n\'est pas un fichier OPML valide';

  @override
  String get errorDuplicateSource => 'Tu es déjà abonné à cette source';

  @override
  String get errorNotFound => 'Introuvable';

  @override
  String get errorFeedDiscoveryFailed =>
      'Nous n\'avons pas pu détecter le flux automatiquement. Colle l\'URL exacte du flux RSS (par exemple, se terminant par /feed ou .xml).';

  @override
  String get errorNoActiveSession =>
      'Tu as besoin d\'une session active pour ça';

  @override
  String get errorAccountDeletionFailed =>
      'Nous n\'avons pas pu supprimer ton compte. Réessaie.';

  @override
  String get errorGoogleTokenMissing =>
      'Google n\'a pas renvoyé de jeton valide. Réessaie.';

  @override
  String get errorAppleTokenMissing =>
      'Apple n\'a pas renvoyé de jeton valide. Réessaie.';

  @override
  String get errorAuthProviderError =>
      'Une erreur est survenue lors de la connexion. Réessaie.';

  @override
  String get errorEmptyUrl => 'Entre une URL valide';

  @override
  String get errorOpmlNoFeedsFound =>
      'Aucun flux n\'a été trouvé dans ce fichier';

  @override
  String get errorGenerationFailed => 'Une erreur est survenue. Réessaie.';

  @override
  String get errorAiUsageLimitReached =>
      'Tu as atteint la limite quotidienne d\'utilisation de l\'IA. Réessaie demain.';

  @override
  String get errorContentBlocked =>
      'Nous n\'avons pas pu résumer cet article en raison de la politique de contenu du fournisseur d\'IA.';

  @override
  String get errorSubscriptionRequired => 'Cela nécessite un abonnement actif.';

  @override
  String get errorArticleTooLongToSummarize =>
      'Cet article est trop long pour être résumé automatiquement.';

  @override
  String get errorCloudSyncFailed =>
      'Nous n\'avons pas pu synchroniser avec le serveur. Réessaie.';

  @override
  String get errorSubscriptionOffersUnavailable =>
      'Nous n\'avons pas pu charger les abonnements. Vérifie ta connexion et réessaie.';

  @override
  String get errorPurchaseFailed =>
      'L\'achat n\'a pas pu être finalisé. Réessaie.';

  @override
  String get errorRestoreFailed =>
      'Nous n\'avons pas pu restaurer tes achats. Réessaie.';

  @override
  String get errorInvalidEmailCode =>
      'Ce code est invalide ou a expiré. Vérifie-le ou demande-en un nouveau.';

  @override
  String get errorTooManyAuthRequests =>
      'Trop de demandes en ce moment. Réessaie plus tard ou connecte-toi avec Google ou Apple.';

  @override
  String get errorTooManyAuthRequestsAndroid =>
      'Trop de demandes en ce moment. Réessaie plus tard ou connecte-toi avec Google.';

  @override
  String get errorInvalidEmail => 'Entre une adresse e-mail valide.';

  @override
  String get errorUnknown => 'Une erreur inattendue s\'est produite';

  @override
  String get paywallTitle => 'Reevo Premium';

  @override
  String get paywallSubtitle =>
      'Ton résumé quotidien chaque jour et jusqu\'à 25 résumés d\'articles par jour.';

  @override
  String get paywallPlanMonthly => 'Mensuel';

  @override
  String get paywallPlanAnnual => 'Annuel';

  @override
  String paywallPricePerMonth(String price) {
    return '$price / mois';
  }

  @override
  String paywallPricePerYear(String price) {
    return '$price / an';
  }

  @override
  String paywallFreeTrialBadge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours offerts',
      one: '1 jour offert',
    );
    return '$_temp0';
  }

  @override
  String paywallCtaStartTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Commencer l\'essai gratuit de $days jours',
      one: 'Commencer l\'essai gratuit de 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get paywallCtaSubscribe => 'S\'abonner';

  @override
  String paywallLegalTrial(int days, String price) {
    return 'Après ton essai gratuit de $days jours, l\'abonnement se renouvelle automatiquement à $price par an, sauf si tu l\'annules au moins 24 heures avant la fin de l\'essai. Le paiement est prélevé sur ton compte Apple ID.';
  }

  @override
  String paywallLegalTrialPlay(int days, String price) {
    return 'Après ton essai gratuit de $days jours, l\'abonnement se renouvelle automatiquement à $price par an, sauf si tu l\'annules au moins 24 heures avant la fin de l\'essai. Le paiement est prélevé sur ton compte Google Play. Tu peux annuler à tout moment dans les réglages des abonnements de Google Play.';
  }

  @override
  String paywallLegalMonthly(String price) {
    return 'L\'abonnement se renouvelle automatiquement à $price par mois, sauf si tu l\'annules au moins 24 heures avant la fin de la période en cours. Le paiement est prélevé sur ton compte Apple ID.';
  }

  @override
  String paywallLegalMonthlyPlay(String price) {
    return 'L\'abonnement se renouvelle automatiquement à $price par mois, sauf si tu l\'annules avant la fin de la période en cours. Le paiement est prélevé sur ton compte Google Play. Tu peux annuler à tout moment dans les réglages des abonnements de Google Play.';
  }

  @override
  String paywallLegalAnnual(String price) {
    return 'L\'abonnement se renouvelle automatiquement à $price par an, sauf si tu l\'annules au moins 24 heures avant la fin de la période en cours. Le paiement est prélevé sur ton compte Apple ID.';
  }

  @override
  String paywallLegalAnnualPlay(String price) {
    return 'L\'abonnement se renouvelle automatiquement à $price par an, sauf si tu l\'annules avant la fin de la période en cours. Le paiement est prélevé sur ton compte Google Play. Tu peux annuler à tout moment dans les réglages des abonnements de Google Play.';
  }

  @override
  String get paywallTermsLink => 'Conditions d\'utilisation';

  @override
  String get paywallPrivacyLink => 'Politique de confidentialité';

  @override
  String get paywallRetry => 'Réessayer';

  @override
  String get commonRestorePurchases => 'Restaurer les achats';

  @override
  String get commonRestoreNothingFound =>
      'Nous n\'avons trouvé aucun achat à restaurer.';

  @override
  String get commonRestoreSuccess => 'Achats restaurés.';

  @override
  String get commonManageSubscription => 'Gérer l\'abonnement';

  @override
  String get accountDeleteSubscriptionNotice =>
      'Supprimer ton compte n\'annule pas ton abonnement Apple. Annule-le dans les réglages de ton identifiant Apple pour ne plus être facturé.';

  @override
  String get accountDeleteSubscriptionNoticePlay =>
      'Supprimer ton compte n\'annule pas ton abonnement Google Play. Annule-le dans les réglages des abonnements de Google Play pour ne plus être facturé.';

  @override
  String get desktopMenuSettings => 'Paramètres…';

  @override
  String get desktopMenuEdit => 'Édition';

  @override
  String get desktopMenuUndo => 'Annuler';

  @override
  String get desktopMenuRedo => 'Rétablir';

  @override
  String get desktopMenuCut => 'Couper';

  @override
  String get desktopMenuCopy => 'Copier';

  @override
  String get desktopMenuPaste => 'Coller';

  @override
  String get desktopMenuSelectAll => 'Tout sélectionner';

  @override
  String get desktopMenuView => 'Présentation';

  @override
  String get desktopMenuSync => 'Synchroniser';

  @override
  String get desktopMenuSearch => 'Rechercher';

  @override
  String get desktopMenuWindow => 'Fenêtre';

  @override
  String get desktopMenuHelp => 'Aide';

  @override
  String get desktopMenuSupport => 'Assistance Reevo';
}
