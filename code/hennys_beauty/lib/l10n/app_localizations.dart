import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// The app name shown in the app bar
  ///
  /// In en, this message translates to:
  /// **'Henny\'s Beauty'**
  String get appTitle;

  /// Bottom navigation label for Home tab
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Bottom navigation label for Discover tab
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get navDiscover;

  /// Bottom navigation label for Wishlist tab
  ///
  /// In en, this message translates to:
  /// **'My Wishlist'**
  String get navRoutine;

  /// Bottom navigation label for Journal tab
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get navJournal;

  /// Bottom navigation label for Profile tab
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// Main heading on the quiz screen
  ///
  /// In en, this message translates to:
  /// **'Let\'s set up your makeup profile'**
  String get quizHeading;

  /// Subheading on the quiz screen
  ///
  /// In en, this message translates to:
  /// **'Answer 2 quick questions and we\'ll help you discover products you\'ll love.'**
  String get quizSubheading;

  /// Question 1 on quiz and profile screens
  ///
  /// In en, this message translates to:
  /// **'What makeup do you use?'**
  String get quizQ1;

  /// Question 2 on quiz and profile screens
  ///
  /// In en, this message translates to:
  /// **'Any preferences?'**
  String get quizQ2;

  /// Instruction under multi-select chip groups
  ///
  /// In en, this message translates to:
  /// **'Select all that apply.'**
  String get selectAllThatApply;

  /// Submit button on the quiz screen
  ///
  /// In en, this message translates to:
  /// **'Build my profile →'**
  String get quizButton;

  /// Title on the Wishlist screen
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get routineTitle;

  /// Empty state heading on Wishlist screen
  ///
  /// In en, this message translates to:
  /// **'Your wishlist is empty'**
  String get routineEmpty;

  /// Empty state subtitle on Wishlist screen
  ///
  /// In en, this message translates to:
  /// **'Discover products and add them to your wishlist.'**
  String get routineEmptySubtitle;

  /// Title on the Profile screen
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get profileTitle;

  /// Save button on the Profile screen
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get profileSaveButton;

  /// Snackbar message after saving profile
  ///
  /// In en, this message translates to:
  /// **'Profile saved!'**
  String get profileSaved;

  /// Language section label on Profile screen
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// Greeting at the top of the Home tab
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get homeWelcome;

  /// Subtitle under the greeting on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Here\'s your beauty space.'**
  String get homeSubtitle;

  /// Label under the saved-products count on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Saved products (Wishlist)'**
  String get homeStatSaved;

  /// Label under the journal-entries count on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Journal entries'**
  String get homeStatJournal;

  /// Heading for the profile summary section on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get homeProfileTitle;

  /// Shown on the Home tab when the user has no profile yet
  ///
  /// In en, this message translates to:
  /// **'No profile yet — take the quiz to get started.'**
  String get homeProfileEmpty;

  /// Sub-label above the makeup categories chips on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Makeup'**
  String get homeMakeupLabel;

  /// Sub-label above the preferences chips on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get homePreferencesLabel;

  /// Heading for the shortcut tiles section on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get homeQuickActions;

  /// Title of the Discover shortcut tile on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Discover products'**
  String get homeActionDiscoverTitle;

  /// Subtitle of the Discover shortcut tile on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Swipe through makeup picks'**
  String get homeActionDiscoverSub;

  /// Title of the Wishlist shortcut tile on the Home tab
  ///
  /// In en, this message translates to:
  /// **'My Wishlist'**
  String get homeActionWishlistTitle;

  /// Subtitle of the Wishlist shortcut tile, showing how many products are saved
  ///
  /// In en, this message translates to:
  /// **'{count} saved'**
  String homeActionWishlistSub(int count);

  /// Title of the Journal shortcut tile on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get homeActionJournalTitle;

  /// Subtitle of the Journal shortcut tile, showing how many entries are saved
  ///
  /// In en, this message translates to:
  /// **'{count} entries'**
  String homeActionJournalSub(int count);

  /// Title of the Profile shortcut tile on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get homeActionProfileTitle;

  /// Subtitle of the Profile shortcut tile on the Home tab
  ///
  /// In en, this message translates to:
  /// **'Update categories & preferences'**
  String get homeActionProfileSub;

  /// Date header at the top of the journal entry form
  ///
  /// In en, this message translates to:
  /// **'Today — {date}'**
  String journalToday(DateTime date);

  /// Heading above the makeup rating slider in the journal form
  ///
  /// In en, this message translates to:
  /// **'How did your makeup look today?'**
  String get journalRatingQuestion;

  /// Accessibility label for the rating slider, announcing the current value
  ///
  /// In en, this message translates to:
  /// **'Makeup look rating slider, value {value} out of 5'**
  String journalRatingSemantics(int value);

  /// Label under the left end of the rating slider
  ///
  /// In en, this message translates to:
  /// **'Bad'**
  String get journalRatingBad;

  /// Label under the right end of the rating slider
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get journalRatingGreat;

  /// Section label above the notes text field in the journal form
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get journalNotesLabel;

  /// Hint text shown inside the empty notes text field
  ///
  /// In en, this message translates to:
  /// **'How did your makeup look today?'**
  String get journalNotesHint;

  /// Section label above the owned-products chips in the journal form
  ///
  /// In en, this message translates to:
  /// **'My Products'**
  String get journalMyProducts;

  /// Shown in the journal form when the user has no owned products
  ///
  /// In en, this message translates to:
  /// **'No products yet — tap \'I have this product\' on your Wishlist.'**
  String get journalNoProducts;

  /// Button label that opens the full owned-products picker
  ///
  /// In en, this message translates to:
  /// **'See all ({count})'**
  String journalSeeAll(int count);

  /// Label on the take-photo button in the journal form
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get journalTakePhoto;

  /// Accessibility label for the take-photo button
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get journalTakePhotoSemantics;

  /// Accessibility label for the remove-photo icon button
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get journalRemovePhotoSemantics;

  /// Label on the save-entry button in the journal form
  ///
  /// In en, this message translates to:
  /// **'Save Entry'**
  String get journalSaveButton;

  /// Accessibility label for the save-entry button
  ///
  /// In en, this message translates to:
  /// **'Save journal entry'**
  String get journalSaveSemantics;

  /// Snackbar message confirming a journal entry was saved
  ///
  /// In en, this message translates to:
  /// **'Entry saved!'**
  String get journalSaved;

  /// Title of the bottom sheet that lists every owned product
  ///
  /// In en, this message translates to:
  /// **'Your makeup'**
  String get journalSheetTitle;

  /// Button label that closes the owned-products bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get journalSheetDone;

  /// Heading above the list of previously saved journal entries
  ///
  /// In en, this message translates to:
  /// **'Past Entries'**
  String get journalPastEntries;

  /// Empty-state message shown when no journal entries exist yet
  ///
  /// In en, this message translates to:
  /// **'No entries yet.'**
  String get journalNoEntries;

  /// Tooltip for the undo button in the wishlist header
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get wishlistUndoTooltip;

  /// Tooltip for the redo button in the wishlist header
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get wishlistRedoTooltip;

  /// Tooltip for the delete icon on a wishlist entry
  ///
  /// In en, this message translates to:
  /// **'Remove from wishlist'**
  String get wishlistRemoveTooltip;

  /// Button on a wishlist entry that marks the product as owned
  ///
  /// In en, this message translates to:
  /// **'I have this product'**
  String get wishlistHaveProduct;

  /// Badge shown in place of the 'I have this product' button once the entry is marked owned
  ///
  /// In en, this message translates to:
  /// **'Owned'**
  String get wishlistOwnedBadge;

  /// Snackbar message after marking a wishlist product as owned
  ///
  /// In en, this message translates to:
  /// **'{name} added to My Makeup!'**
  String wishlistAddedToMakeup(String name);

  /// Button label that re-runs the product fetch after an error
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get discoverRetry;

  /// Heading shown on the Discover tab once every product has been swiped
  ///
  /// In en, this message translates to:
  /// **'You\'ve seen all products!'**
  String get discoverAllSeenTitle;

  /// Subtitle under the all-seen heading on the Discover tab
  ///
  /// In en, this message translates to:
  /// **'Check your Wishlist tab to see what you saved.'**
  String get discoverAllSeenSubtitle;

  /// Counter shown at the top of the Discover tab indicating how many cards are still to swipe
  ///
  /// In en, this message translates to:
  /// **'{count} products left'**
  String discoverProductsLeft(int count);

  /// Accessibility label for the skip floating action button
  ///
  /// In en, this message translates to:
  /// **'Skip product'**
  String get discoverSkipSemantics;

  /// Accessibility label for the save-to-wishlist floating action button
  ///
  /// In en, this message translates to:
  /// **'Save product to wishlist'**
  String get discoverSaveSemantics;

  /// Error message shown when the Makeup API returns no products
  ///
  /// In en, this message translates to:
  /// **'No products found. Try different preferences.'**
  String get discoverError;

  /// Accessibility label that wraps a product card on the Discover tab
  ///
  /// In en, this message translates to:
  /// **'{name} by {brand}. Swipe right to save, swipe left to skip.'**
  String productCardSemantics(String name, String brand);

  /// Large overlay label that appears while dragging a product card to the right
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get productCardSaveOverlay;

  /// Large overlay label that appears while dragging a product card to the left
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get productCardSkipOverlay;

  /// Placeholder text shown when a product has no image or the image fails to load
  ///
  /// In en, this message translates to:
  /// **'No image'**
  String get productCardNoImage;

  /// Accessibility label wrapping a past journal entry card
  ///
  /// In en, this message translates to:
  /// **'Journal entry from {date}. Rating {rating} out of 5.'**
  String journalEntrySemantics(DateTime date, int rating);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
