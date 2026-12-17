// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Reevo';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonSave => 'Save';

  @override
  String get commonToday => 'Today';

  @override
  String get commonYesterday => 'Yesterday';

  @override
  String get inboxSyncingSources => 'Syncing sources...';

  @override
  String get inboxOfflineSyncMessage =>
      'You\'re offline. Downloaded articles are still available.';

  @override
  String inboxSourcesFailedToSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sources couldn\'t sync.',
      one: '1 source couldn\'t sync.',
    );
    return '$_temp0';
  }

  @override
  String get inboxOnboardingTitle => 'Welcome to Reevo';

  @override
  String get inboxOnboardingSubtitle =>
      'Your space to read your sources outside of email.';

  @override
  String get inboxOnboardingAddFirstSourceButton => 'Add your first source';

  @override
  String get inboxUpToDateTitle => 'You\'re all caught up';

  @override
  String get inboxUpToDateSubtitle => 'Pull to refresh.';

  @override
  String get commonSelectArticleTitle => 'Select an article';

  @override
  String get commonSelectArticleSubtitle =>
      'Choose an article from the list to read it here.';

  @override
  String get readerRemoveFavoriteTooltip => 'Remove from favorites';

  @override
  String get readerAddFavoriteTooltip => 'Add to favorites';

  @override
  String get readerOpenInBrowserTooltip => 'View in browser';

  @override
  String get readerTruncatedContentHint =>
      'This feed doesn\'t include the full article. Tap here to read it on the original site.';

  @override
  String get articleSummaryButtonTooltip => 'Summarize article';

  @override
  String get articleSummarySheetTitle => 'Summary';

  @override
  String get articleSummaryMentionsTitle => 'Mentioned in this article';

  @override
  String articleSummaryRemainingToday(int count) {
    return '$count left today';
  }

  @override
  String articleSummaryLimitReachedTitle(int limit) {
    return 'You\'ve used all $limit summaries for today';
  }

  @override
  String get articleSummaryLimitReachedSubtitle =>
      'They\'re back tomorrow at 00:00.';

  @override
  String get articleSummaryFreeTierExhaustedTitle =>
      'You\'ve used today\'s free summary';

  @override
  String get articleSummaryFreeTierExhaustedSubtitle =>
      'Get Premium for more summaries every day.';

  @override
  String get articleSummaryFreeTierExhaustedButton => 'Get Premium';

  @override
  String get favoritesEmptyTitle => 'No favorites yet';

  @override
  String get favoritesEmptySubtitle =>
      'Open an article and tap the star to save it here.';

  @override
  String get archiveEmptyTitle => 'No read articles';

  @override
  String get archiveEmptySubtitle =>
      'Read and unread articles will be archived automatically.';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonClose => 'Close';

  @override
  String get commonCopy => 'Copy';

  @override
  String get sourcesAddSourceTooltip => 'Add source';

  @override
  String get sourcesEmptyTitle => 'You don\'t have any sources yet';

  @override
  String get sourcesEmptySubtitle => 'Add your first source to start reading.';

  @override
  String get sourcesAddFirstSourceButton => 'Add my first source';

  @override
  String get sourcesEditNameMenuItem => 'Edit name';

  @override
  String sourcesAddedSnackbar(String name) {
    return '\"$name\" added.';
  }

  @override
  String get sourcesAddScreenTitle => 'Add source';

  @override
  String get sourcesAddInstructions =>
      'Paste the site link (or the RSS feed URL if you have it).';

  @override
  String get sourcesFeedUrlLabel => 'Feed URL';

  @override
  String get sourcesSearchingHeuristics =>
      'Searching several possible places...';

  @override
  String get sourcesOtherWaysToAdd => 'Other ways to add';

  @override
  String get sourcesImportOpmlTitle => 'Import from OPML';

  @override
  String get sourcesImportOpmlDescription =>
      'Bring your subscriptions from another feed reader.';

  @override
  String get sourcesEmailGeneratedDialogTitle => 'Address generated';

  @override
  String get sourcesEmailGeneratedDialogBody =>
      'Subscribe to the newsletter using this address. The first email may take a few minutes to arrive.';

  @override
  String get sourcesEmailCopiedSnackbar => 'Address copied.';

  @override
  String get sourcesAlreadySubscribedButton => 'I already subscribed';

  @override
  String get sourcesGenerateEmailTitle => 'Generate email address';

  @override
  String get sourcesGenerateEmailDescription =>
      'For newsletters without RSS: emails become articles.';

  @override
  String get sourcesGenerateEmailExpandedHint =>
      'We\'ll give you a unique address. Subscribe the newsletter with it and every email that arrives will appear here.';

  @override
  String get sourceDetailEmptyTitle => 'No posts';

  @override
  String get sourceDetailEmptySubtitle =>
      'There are no articles from this source yet.';

  @override
  String get sourcesSelectSourceTitle => 'Select a source';

  @override
  String get sourcesSelectSourceSubtitle =>
      'Choose a source from the list to see its articles.';

  @override
  String sourcesOpmlImportedOnly(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sources imported.',
      one: '1 source imported.',
    );
    return '$_temp0';
  }

  @override
  String sourcesOpmlImportedWithFailures(int imported, int failed) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported imported',
      one: '1 imported',
    );
    String _temp1 = intl.Intl.pluralLogic(
      failed,
      locale: localeName,
      other: '$failed failed',
      one: '1 failed',
    );
    return '$_temp0, $_temp1.';
  }

  @override
  String get sourcesImportOpmlScreenTitle => 'Import OPML';

  @override
  String get sourcesValidatingFeeds => 'Validating feeds…';

  @override
  String get sourcesImportingSources => 'Importing sources…';

  @override
  String sourcesValidatingMoreFeeds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Validating $count more feeds…',
      one: 'Validating 1 more feed…',
    );
    return '$_temp0';
  }

  @override
  String get sourcesImportButton => 'Import';

  @override
  String sourcesImportButtonWithCount(int count) {
    return 'Import ($count)';
  }

  @override
  String get sourcesAlreadySubscribed => 'Already subscribed';

  @override
  String get sourcesFeedValidationFailed => 'Couldn\'t validate the feed.';

  @override
  String get sourcesDeleteDialogTitle => 'Delete source';

  @override
  String sourcesDeleteDialogBody(String name) {
    return 'Delete \"$name\"? Its articles that aren\'t saved as favorites will also be deleted.';
  }

  @override
  String get sourcesEditNameDialogTitle => 'Edit name';

  @override
  String get sourcesEditNameFieldLabel => 'Name';

  @override
  String get summariesEmptyTitle => 'No summaries yet';

  @override
  String get summariesEmptySubtitle =>
      'You don\'t have any summaries yet. One will be created automatically later on and will show up here.';

  @override
  String summaryDetailTitle(String date) {
    return 'Summary for $date';
  }

  @override
  String summaryDetailArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles summarized',
      one: '1 article summarized',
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
    return '$_temp0 from $_temp1';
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
  String get inboxSummaryCardTitle => 'Today\'s summary';

  @override
  String get inboxSummaryCardCta => 'Read';

  @override
  String get inboxSummaryCardOpen => 'Open';

  @override
  String get inboxSummaryCardDismiss => 'Dismiss';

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
  String get summariesSelectArticleTitle => 'Select an article';

  @override
  String get summariesSelectArticleSubtitle =>
      'Open an article from the summary to read it here.';

  @override
  String get loginSubtitle => 'Sign in to continue';

  @override
  String get loginContinueWithGoogle => 'Continue with Google';

  @override
  String get loginContinueWithApple => 'Continue with Apple';

  @override
  String get loginContinueWithEmail => 'Continue with email';

  @override
  String get loginOrSeparator => 'or';

  @override
  String get loginEmailTitle => 'Sign in with email';

  @override
  String get loginEmailSubtitle => 'We\'ll send a 6-digit code to your email.';

  @override
  String get loginEmailFieldLabel => 'Email';

  @override
  String get loginEmailLinkedAccountsHint =>
      'Signed in before with Apple or Google? Use that same method to see your data.';

  @override
  String get loginEmailLinkedAccountsHintAndroid =>
      'Signed in before with Google? Use that same method to see your data.';

  @override
  String get loginSendCode => 'Send code';

  @override
  String get loginCodeTitle => 'Enter the code';

  @override
  String loginCodeSubtitle(String email) {
    return 'We sent a 6-digit code to $email. It expires in 10 minutes.';
  }

  @override
  String get loginCodeFieldLabel => '6-digit code';

  @override
  String get loginVerifyCode => 'Verify';

  @override
  String get loginResendCode => 'Resend code';

  @override
  String loginResendCodeIn(int seconds) {
    return 'Resend code in ${seconds}s';
  }

  @override
  String get loginChangeEmail => 'Change email';

  @override
  String get accountDeleteDialogTitle => 'Delete account';

  @override
  String get accountDeleteDialogBody =>
      'This action is irreversible: your account and all your data (sources, articles, favorites, and summaries) will be deleted. This cannot be undone.';

  @override
  String get navInbox => 'Inbox';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navArchive => 'Read';

  @override
  String get navSources => 'Sources';

  @override
  String get navSummaries => 'Summaries';

  @override
  String get navSearchHintSources => 'Search by name or author...';

  @override
  String get navSearchHintArticles => 'Search by title, source or author...';

  @override
  String get navExportData => 'Export my data';

  @override
  String get navSignOut => 'Sign out';

  @override
  String get navSettings => 'Settings';

  @override
  String get settingsScreenTitle => 'Settings';

  @override
  String get settingsAccountTierSectionTitle => 'Your account';

  @override
  String get settingsAccountTierFree => 'Free';

  @override
  String get settingsAccountTierPremium => 'Premium';

  @override
  String get settingsAccountTierUpgradeButton => 'Get Premium';

  @override
  String get settingsDataAndSessionSectionTitle => 'Data and session';

  @override
  String get settingsSignOutUnsyncedTitle => 'You may have unsynced changes';

  @override
  String get settingsSignOutUnsyncedBody =>
      'We couldn\'t sync your latest changes with the server. If you sign out now, they might be lost.';

  @override
  String get settingsSignOutUnsyncedConfirm => 'Sign out anyway';

  @override
  String get settingsThemeSectionTitle => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String commonDaysAgoShort(int count) {
    return '${count}d';
  }

  @override
  String get commonNoSearchResults => 'No results';

  @override
  String get webViewOriginalArticle => 'Original article';

  @override
  String get errorNetwork => 'No internet connection';

  @override
  String get errorTimeout => 'The request took too long';

  @override
  String get errorInvalidFeedUrl =>
      'We couldn\'t find a valid feed at this URL';

  @override
  String get errorInvalidOpmlFile => 'This file isn\'t a valid OPML file';

  @override
  String get errorDuplicateSource =>
      'You\'re already subscribed to this source';

  @override
  String get errorNotFound => 'Not found';

  @override
  String get errorFeedDiscoveryFailed =>
      'We couldn\'t detect the feed automatically. Paste the exact RSS feed URL (for example, ending in /feed or .xml).';

  @override
  String get errorNoActiveSession => 'You need an active session for this';

  @override
  String get errorAccountDeletionFailed =>
      'We couldn\'t delete your account. Please try again.';

  @override
  String get errorGoogleTokenMissing =>
      'Google didn\'t return a valid token. Please try again.';

  @override
  String get errorAppleTokenMissing =>
      'Apple didn\'t return a valid token. Please try again.';

  @override
  String get errorAuthProviderError =>
      'Something went wrong signing you in. Please try again.';

  @override
  String get errorEmptyUrl => 'Enter a valid URL';

  @override
  String get errorOpmlNoFeedsFound => 'No feeds were found in this file';

  @override
  String get errorGenerationFailed => 'Something went wrong. Please try again.';

  @override
  String get errorAiUsageLimitReached =>
      'You\'ve reached today\'s AI usage limit. Try again tomorrow.';

  @override
  String get errorContentBlocked =>
      'We couldn\'t summarize this article because of the AI provider\'s content policy.';

  @override
  String get errorSubscriptionRequired =>
      'This requires an active subscription.';

  @override
  String get errorArticleTooLongToSummarize =>
      'This article is too long to summarize automatically.';

  @override
  String get errorCloudSyncFailed =>
      'We couldn\'t sync with the server. Please try again.';

  @override
  String get errorSubscriptionOffersUnavailable =>
      'We couldn\'t load the subscription plans. Check your connection and try again.';

  @override
  String get errorPurchaseFailed =>
      'The purchase couldn\'t be completed. Please try again.';

  @override
  String get errorRestoreFailed =>
      'We couldn\'t restore your purchases. Please try again.';

  @override
  String get errorInvalidEmailCode =>
      'That code is invalid or has expired. Check it or request a new one.';

  @override
  String get errorTooManyAuthRequests =>
      'Too many requests right now. Try again later or sign in with Google or Apple.';

  @override
  String get errorTooManyAuthRequestsAndroid =>
      'Too many requests right now. Try again later or sign in with Google.';

  @override
  String get errorInvalidEmail => 'Enter a valid email address.';

  @override
  String get errorUnknown => 'Something unexpected happened';

  @override
  String get paywallTitle => 'Reevo Premium';

  @override
  String get paywallSubtitle =>
      'Your daily summary every day, and up to 25 article summaries a day.';

  @override
  String get paywallPlanMonthly => 'Monthly';

  @override
  String get paywallPlanAnnual => 'Annual';

  @override
  String paywallPricePerMonth(String price) {
    return '$price / month';
  }

  @override
  String paywallPricePerYear(String price) {
    return '$price / year';
  }

  @override
  String paywallFreeTrialBadge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days free',
      one: '1 day free',
    );
    return '$_temp0';
  }

  @override
  String paywallCtaStartTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Start $days-day free trial',
      one: 'Start 1-day free trial',
    );
    return '$_temp0';
  }

  @override
  String get paywallCtaSubscribe => 'Subscribe';

  @override
  String paywallLegalTrial(int days, String price) {
    return 'After your $days-day free trial, the subscription renews automatically at $price per year unless you cancel at least 24 hours before the trial ends. Payment is charged to your Apple ID account.';
  }

  @override
  String paywallLegalTrialPlay(int days, String price) {
    return 'After your $days-day free trial, the subscription renews automatically at $price per year unless you cancel at least 24 hours before the trial ends. Payment is charged to your Google Play account. You can cancel anytime in your Google Play subscription settings.';
  }

  @override
  String paywallLegalMonthly(String price) {
    return 'The subscription renews automatically at $price per month unless you cancel at least 24 hours before the end of the current period. Payment is charged to your Apple ID account.';
  }

  @override
  String paywallLegalMonthlyPlay(String price) {
    return 'The subscription renews automatically at $price per month unless you cancel before the end of the current period. Payment is charged to your Google Play account. You can cancel anytime in your Google Play subscription settings.';
  }

  @override
  String paywallLegalAnnual(String price) {
    return 'The subscription renews automatically at $price per year unless you cancel at least 24 hours before the end of the current period. Payment is charged to your Apple ID account.';
  }

  @override
  String paywallLegalAnnualPlay(String price) {
    return 'The subscription renews automatically at $price per year unless you cancel before the end of the current period. Payment is charged to your Google Play account. You can cancel anytime in your Google Play subscription settings.';
  }

  @override
  String get paywallTermsLink => 'Terms of Service';

  @override
  String get paywallPrivacyLink => 'Privacy Policy';

  @override
  String get paywallRetry => 'Retry';

  @override
  String get commonRestorePurchases => 'Restore purchases';

  @override
  String get commonRestoreNothingFound =>
      'We couldn\'t find any purchases to restore.';

  @override
  String get commonRestoreSuccess => 'Purchases restored.';

  @override
  String get commonManageSubscription => 'Manage subscription';

  @override
  String get accountDeleteSubscriptionNotice =>
      'Deleting your account doesn\'t cancel your Apple subscription. Cancel it in your Apple ID settings so you aren\'t charged again.';

  @override
  String get accountDeleteSubscriptionNoticePlay =>
      'Deleting your account doesn\'t cancel your Google Play subscription. Cancel it in your Google Play subscription settings so you aren\'t charged again.';

  @override
  String get desktopMenuSettings => 'Settings…';

  @override
  String get desktopMenuEdit => 'Edit';

  @override
  String get desktopMenuUndo => 'Undo';

  @override
  String get desktopMenuRedo => 'Redo';

  @override
  String get desktopMenuCut => 'Cut';

  @override
  String get desktopMenuCopy => 'Copy';

  @override
  String get desktopMenuPaste => 'Paste';

  @override
  String get desktopMenuSelectAll => 'Select All';

  @override
  String get desktopMenuView => 'View';

  @override
  String get desktopMenuSync => 'Sync';

  @override
  String get desktopMenuSearch => 'Search';

  @override
  String get desktopMenuWindow => 'Window';

  @override
  String get desktopMenuHelp => 'Help';

  @override
  String get desktopMenuSupport => 'Reevo Support';
}
