// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Henny\'s Beauty';

  @override
  String get navHome => 'Home';

  @override
  String get navDiscover => 'Discover';

  @override
  String get navRoutine => 'My Wishlist';

  @override
  String get navJournal => 'Journal';

  @override
  String get navProfile => 'Profile';

  @override
  String get quizHeading => 'Let\'s set up your makeup profile';

  @override
  String get quizSubheading =>
      'Answer 2 quick questions and we\'ll help you discover products you\'ll love.';

  @override
  String get quizQ1 => 'What makeup do you use?';

  @override
  String get quizQ2 => 'Any preferences?';

  @override
  String get selectAllThatApply => 'Select all that apply.';

  @override
  String get quizButton => 'Build my profile →';

  @override
  String get routineTitle => 'Wishlist';

  @override
  String get routineEmpty => 'Your wishlist is empty';

  @override
  String get routineEmptySubtitle =>
      'Discover products and add them to your wishlist.';

  @override
  String get profileTitle => 'My Profile';

  @override
  String get profileSaveButton => 'Save changes';

  @override
  String get profileSaved => 'Profile saved!';

  @override
  String get profileLanguage => 'Language';

  @override
  String get homeWelcome => 'Welcome back';

  @override
  String get homeSubtitle => 'Here\'s your beauty space.';

  @override
  String get homeStatSaved => 'Saved products (Wishlist)';

  @override
  String get homeStatJournal => 'Journal entries';

  @override
  String get homeProfileTitle => 'Your profile';

  @override
  String get homeProfileEmpty =>
      'No profile yet — take the quiz to get started.';

  @override
  String get homeMakeupLabel => 'Makeup';

  @override
  String get homePreferencesLabel => 'Preferences';

  @override
  String get homeQuickActions => 'Quick actions';

  @override
  String get homeActionDiscoverTitle => 'Discover products';

  @override
  String get homeActionDiscoverSub => 'Swipe through makeup picks';

  @override
  String get homeActionWishlistTitle => 'My Wishlist';

  @override
  String homeActionWishlistSub(int count) {
    return '$count saved';
  }

  @override
  String get homeActionJournalTitle => 'Journal';

  @override
  String homeActionJournalSub(int count) {
    return '$count entries';
  }

  @override
  String get homeActionProfileTitle => 'Edit profile';

  @override
  String get homeActionProfileSub => 'Update categories & preferences';

  @override
  String journalToday(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Today — $dateString';
  }

  @override
  String get journalRatingQuestion => 'How did your makeup look today?';

  @override
  String journalRatingSemantics(int value) {
    return 'Makeup look rating slider, value $value out of 5';
  }

  @override
  String get journalRatingBad => 'Bad';

  @override
  String get journalRatingGreat => 'Great';

  @override
  String get journalNotesLabel => 'Notes';

  @override
  String get journalNotesHint => 'How did your makeup look today?';

  @override
  String get journalMyProducts => 'My Products';

  @override
  String get journalNoProducts =>
      'No products yet — tap \'I have this product\' on your Wishlist.';

  @override
  String journalSeeAll(int count) {
    return 'See all ($count)';
  }

  @override
  String get journalTakePhoto => 'Take Photo';

  @override
  String get journalTakePhotoSemantics => 'Take a photo';

  @override
  String get journalRemovePhotoSemantics => 'Remove photo';

  @override
  String get journalSaveButton => 'Save Entry';

  @override
  String get journalSaveSemantics => 'Save journal entry';

  @override
  String get journalSaved => 'Entry saved!';

  @override
  String get journalSheetTitle => 'Your makeup';

  @override
  String get journalSheetDone => 'Done';

  @override
  String get journalPastEntries => 'Past Entries';

  @override
  String get journalNoEntries => 'No entries yet.';

  @override
  String get wishlistUndoTooltip => 'Undo';

  @override
  String get wishlistRedoTooltip => 'Redo';

  @override
  String get wishlistRemoveTooltip => 'Remove from wishlist';

  @override
  String get wishlistHaveProduct => 'I have this product';

  @override
  String get wishlistOwnedBadge => 'Owned';

  @override
  String wishlistAddedToMakeup(String name) {
    return '$name added to My Makeup!';
  }

  @override
  String get discoverRetry => 'Retry';

  @override
  String get discoverAllSeenTitle => 'You\'ve seen all products!';

  @override
  String get discoverAllSeenSubtitle =>
      'Check your Wishlist tab to see what you saved.';

  @override
  String discoverProductsLeft(int count) {
    return '$count products left';
  }

  @override
  String get discoverSkipSemantics => 'Skip product';

  @override
  String get discoverSaveSemantics => 'Save product to wishlist';

  @override
  String get discoverError => 'No products found. Try different preferences.';

  @override
  String productCardSemantics(String name, String brand) {
    return '$name by $brand. Swipe right to save, swipe left to skip.';
  }

  @override
  String get productCardSaveOverlay => 'Save';

  @override
  String get productCardSkipOverlay => 'Skip';

  @override
  String get productCardNoImage => 'No image';

  @override
  String journalEntrySemantics(DateTime date, int rating) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Journal entry from $dateString. Rating $rating out of 5.';
  }
}
