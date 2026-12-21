# Henny's Beauty

A bilingual (English/Spanish) makeup companion app built with Flutter and Dart. Discover products by swiping, save a wishlist with undo/redo, and keep a photo journal of your looks.

**Built by:** Helen Jiang and Jenny Hoang

**Tech:** Flutter, Dart, Provider, REST API, json_serializable

## About This App

Henny’s Beauty is a personal makeup companion for college students who want to find new products that match their values, keep track of what they already have, and remember which looks or products actually worked for them.

For many students, building a makeup collection in college can get really expensive and stressful. When people search things like “best cruelty-free foundation” on Google or Sephora, there are way too many choices and none of them really feel personal. TikTok recommendations can be fun to watch, but they disappear fast and don’t help users remember what they already bought or if they even liked it before. This leads students to end up wasting money on products that don’t really fit them, and later forget which makeup products actually worked. Especially during busy times like exam week, self-care is usually the first thing people stop focusing on.

The app is also bilingual (English / Spanish), works offline once products have been fetched, and persists all user data (profile, wishlist, journal entries with photos) locally on the device. No account, no cloud, no advertising.

### The five tabs

- Home: a dashboard that shows how many products the user saved, journal entries, profile tags, and quick shortcuts to the other tabs.
- Discover: a swipeable card section connected to the Makeup API. Users can swipe right or tap the heart button to save products, or swipe left / tap the X to skip them.
- My Wishlist: a reorderable list of saved makeup products with undo and redo support. Users can also mark products as owned so they move into My Makeup.
- Journal: lets users log their makeup look for the day with ratings, notes, photos taken inside the app, and the products they used.
- Profile: users can update the quiz answers from when they first opened the app and also switch the language between English and Spanish.

When the app is launched for the first time, users take a short quiz about their favorite makeup categories and product values. The app then uses these answers to decide what products should appear and be filtered in the Discover tab.


## Build Instructions

### Prerequisites
- Flutter SDK 3.11.4 or newer
- macOS with Xcode and CocoaPods installed (for iOS builds)
- A target device or simulator — macOS, iOS, and Android are all supported

### 1. Clone Repo

```bash
git clone git@gitlab.cs.washington.edu:cse340-26sp-students/as-final-xjiang04-htn2502.git
cd as-final-xjiang04-htn2502/code/hennys_beauty
```

### 2. Install Dependencies

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### 3. Run App

```bash
flutter run
```

### 4. Backend API (Makeup API)
- The app fetches makeup product data from the public Makeup API at https://makeup-api.herokuapp.com/api/v1/products.json.
- No API key or authentication is required.
- HTTP requests are filtered by `product_type` and tag values based on the user's quiz answers.
- The response is parsed into Product objects in lib/models/product.dart, then displayed as swipeable cards in the Discover tab.
- If the API is unreachable, the Discover tab shows a localized "No products found" message with a Retry button.


## Requirements

### Packages
All third-party packages are declared in `pubspec.yaml` and installed by `flutter pub get`. The non-standard ones are:
- provider: State management for the four ChangeNotifier providers
- path_provider: Resolves the device's documents directory for JSON file storage
- http: HTTP client for the Makeup API
- image_picker: Camera capture on iOS / Android, file picker fallback on macOS
- flutter_localizations: Material / Cupertino translations for non-English locales
- json_annotation: Generated symmetric fromJson / toJson for persisted models
- intl: Locale-aware date formatting
- json_serializable + build_runner: Code generation for `fromJson` / `toJson`
- google_fonts: Custom typography from Google Fonts

### API Keys
No API keys are required.

### Platform Permissions
- **iOS** (`ios/Runner/Info.plist`): `NSCameraUsageDescription` and `NSPhotoLibraryUsageDescription` for the journal photo feature.
- **macOS** (`macos/Runner/{DebugProfile,Release}.entitlements`): `com.apple.security.network.client` for the Makeup API, and `com.apple.security.files.user-selected.read-only` for the file picker.

## Project Layout
- `pubspec.yaml`: Dependencies and the `l10n: generate: true` flag.
- `l10n.yaml`: `flutter gen-l10n` config.
- `lib/main.dart`: Sets up the app
- `lib/theme.dart`: Centralized color palette (`AppColors`) and `ThemeData` setup
- `lib/l10n/`: Internationalization
    - `app_en.arb`: English strings
    - `app_es.arb`: Spanish translations
    - `app_localizations*.dart`: Auto-generated from the `.arb` files
- `lib/models/`: Plain data classes
    - `user_profile.dart`: Quiz answers + active locale code
    - `wishlist_entry.dart`: Saved product with owned/tag state
    - `journal_entry.dart`: Daily look (rating, notes, photo path, products)
    - `product.dart`: API-only product (hand-written `fromJson`)
    - `*.g.dart`: Codegen output for `json_serializable` (do not edit)
- `lib/providers/`: ChangeNotifier state
    - `user_provider.dart`: Profile + current locale, persists changes
    - `product_provider.dart`: Latest API fetch results + loading state
    - `wishlist_provider.dart`: Wishlist + undo/redo snapshot history
    - `journal_provider.dart`: Journal entries, loads on startup
- `lib/services/`: External integrations
    - `api_service.dart`: Makeup API HTTP client (parallel fetch via `Future.wait`)
    - `storage_service.dart`: JSON file reader/writer via `path_provider`
- `lib/views/`: For different screens/tab views
    - `quiz_view.dart`: A short quiz for the user to answer and then set up the profile
    - `home_view.dart`: Scaffold + bottom `NavigationBar`
    - `home_tab.dart`: Landing dashboard with stats and shortcuts
    - `discover_view.dart`: Shows filtered products and swipe to save
    - `wishlist_view.dart`: Reorderable list + undo/redo buttons
    - `journal_view.dart`: Entry form + past entries below
    - `profile_view.dart`: Edit profile + language switcher
- `lib/widgets/`: Reusable UI components
    - `product_card.dart`: Swipeable card with pan-gesture rotation + drag overlay
    - `journal_entry_card.dart`: Past-entry tile with `CustomPainter` rating arc

### Where to find each course technique
- Accessing phone sensors (camera): `lib/views/journal_view.dart`, `_takePhoto`
- Querying web services using APIs: `lib/services/api_service.dart`
- Drawing with Canvas: `lib/widgets/journal_entry_card.dart`, `_RatingArcPainter`
- Gesture detection beyond `onTap`: `lib/widgets/product_card.dart`, `lib/views/wishlist_view.dart`
- Undo and Redo: `lib/providers/wishlist_provider.dart`
- Data persistence: `lib/services/storage_service.dart`
- Internationalization: `lib/l10n/`, `lib/views/profile_view.dart`
