# Reflection

## Course Topics Applied

### Dart & Flutter
Dart is basically the base of everything in the app. We use named and required parameters in all model constructors like UserProfile, WishlistEntry, JournalEntry, and Product. Null safety is used everywhere, so things like JournalEntry.photo are nullable because not every entry has an image, but most other fields are required so missing data gets caught early. We also use factory constructors for JSON parsing with json_serializable, and async and await whenever we deal with storage or network calls. On the Flutter side, the app is built with the normal widget structure like MaterialApp, Scaffold, AppBar, and NavigationBar, and we mix stateless and stateful widgets depending on if the UI needs to change or hold local state, like forms and swipe actions.

### Async I/O
Async I/O is used in both local storage and API calls. StorageService reads and writes JSON files using dart:io Future-based operations, while ApiService sends GET requests to the Makeup API using the http package and parses the response with jsonDecode. Both are wrapped in try/catch so errors like missing files or network issues do not crash the app, and the user just sees empty data or a “no products found” message instead.

### Providers
We have set up four ChangeNotifier providers: UserProvider, WishlistProvider, JournalProvider, and ProductProvider which uses MultiProvider in main.dart. Each provider handles its own part of the app, and views use context.watch, Consumer, or context.read depending on whether they need to rebuild or just call a method. This setup keeps updates efficient so only the parts of the UI that depend on changed data get rebuilt.

### Stateful Widgets
Stateful widgets are used in screens like QuizView, ProfileView, JournalView, and ProductCard because they need to keep track of user changes before anything is saved. A TextEditingController is used for the journal notes so when .clear() is called after saving, the actual visible text field gets reset properly. Inputs like Slider, FilterChip, SegmentedButton, and CheckboxListTile are used to collect user selections, and the state is stored in private variables inside the State class and updated using setState whenever something changes.

### Navigation
The app uses two navigation patterns. The bottom NavigationBar in HomeView switches between the five main tabs by just swapping the displayed widget, so there is no navigation stack and it stays lightweight. When the user finishes the quiz, the app moves from QuizView to HomeView using Navigator.pushReplacement, so they cannot go back to the quiz after first entering the app.

### APIs
ApiService in lib/services/ is responsible for fetching data from the public Makeup API. Since the API only allows one product_type per request, it sends multiple requests in parallel using Future.wait, then combines all the results into a single list. Each JSON response is converted into a Product using Product.fromJson and then filtered based on the user’s preference tags, and the shared http.Client is always closed in a finally block so there are no resource leaks.

### Drawing
The rating indicator on each journal entry is built using a CustomPainter called _RatingArcPainter in lib/widgets/journal_entry_card.dart. It draws a light background circle using Canvas.drawCircle, then draws the rating progress on top using Canvas.drawArc, where the arc length depends on the 1–5 rating value. The painter also overrides shouldRepaint so it only redraws when the rating or color changes, instead of repainting every time the parent widget rebuilds.

### Inclusive Design

Two Inclusive Design Tips the app follows:

- Use redundant cues: The lecture pointed out that we should not depend only on color because some users may have color blindness or see colors differently, so we should always include extra cues like text or icons. The app follows this idea in a few places by pairing color with clear labels or symbols. In the wishlist, owned products show a purple “Owned” badge with both a check icon and the word “Owned,” not just a color highlight. The journal rating uses a colored ring plus a number in the center, and the Discover swipe actions show both color and labels like “Save” or “Skip,” so the meaning stays clear even without relying on color alone.
- Rely on recognition rather than recall: The lecture also mentioned that we should not rely too much on users’ memory, since it's slower and less reliable than recognition, and it's better to show information users can directly pick from instead of forcing them to recall it. The Wishlist and “My Makeup” feature follows this idea by letting the app remember what the user owns instead of making them track it manually. In the journal, the “My Products” section shows owned items as selectable chips so users can just recognize and tap them, and the Profile quiz uses preset chips for categories and preferences instead of asking users to type everything out. Users can still write freely in places like the notes field, but the main flow is designed so they do not have to rely on memory.


## Resources Used
Cite anything (website or other resource) or anyone that assisted you in creating your solution to this assignment.

### From Flutter Documents
Flutter classes & widgets viewed: ` Data Persistence`, `ReorderableListView.builder`, `ReorderableDragStartListener`, `CustomPainter`, `Canvas`, `Paint`, `Path`, `Slider`, `CheckboxListTile`, `FilterChip`, `SegmentedButton`, `DraggableScrollableSheet`, `StatefulBuilder`, `FloatingActionButton`, `Wrap`, `NavigationBar`, `GestureDetector` (`onPanUpdate`, `onPanEnd`), `Transform.translate`, `Transform.rotate`, `ClipRRect`, `Image.network`, `Image.file`, `TextEditingController`, `Semantics`, `MaterialApp.localizationsDelegates`, `MaterialApp.supportedLocales`, `Locale`, `Localizations.localeOf`.

Packages used (beyond what was covered in lecture):
- [`image_picker`](https://pub.dev/packages/image_picker)
- [`json_annotation`](https://pub.dev/packages/json_annotation)
- [`json_serializable`](https://pub.dev/packages/json_serializable)
- [`build_runner`](https://pub.dev/packages/build_runner)
- [`flutter_localizations`](https://pub.dev/packages/flutter_localizations)
- [`intl`](https://pub.dev/packages/intl)
- [`path_provider`](https://pub.dev/packages/path_provider)

### Generative AI
- "Review my code to check if there are any bugs": This was actually very helpful. Claude caught a few real issues we didn’t notice before, like an http client in api_service.dart that was never closed, a mismatch between Product.fromJson and toJson that could have silently dropped data if we ever tried to round-trip it, and a wishlist UX bug where users could keep tapping “I have this product” even after it was already marked as owned. After we applied the fixes, everything worked as expected.


## How the project challenged and deepened our understanding
The hardest part was getting internationalization working across all views, especially fixing things we originally left hardcoded like snackbars, Semantics labels, and date formatting. We solved this using ARB placeholders and locale-aware DateFormat so everything updates correctly per language. Undo/redo was also tricky because we needed a separate index pointer from the history length. Other features built on earlier ideas but in more complex ways, like swipe gestures, parallel API requests with Future.wait, safer JSON serialization, and setting up camera permissions on both iOS and macOS.

## What changed from our original concept
The biggest change from our original idea was switching from a skincare tracker to a makeup app. When we started looking at APIs, we realized that most free skincare APIs were either unreliable or didn’t provide the ingredient and tag data we needed for filtering, while the Makeup API was more stable and already included structured tags like vegan, cruelty-free, and oil-free that matched what we wanted to build. This made the quiz feedback easier to handle since makeup categories are based on what users actually use, not something like “validating skin type.” We kept the same overall structure of quiz, personalized discovery, and tracking, but focused it on makeup instead of skincare, and left the budget filter out because the API does not provide consistent price data.

## Future Work

If we had extra time, we would like to implement:

- Budget filtering: We were not able to implement the “budget filter” feature that was suggested in the feedback we got from our proposal. The main issue is that the Makeup API does not provide reliable price data, since many products have a null price or just a "$" string instead of a real value. If we had more time, we would likely add a manual price field when saving products and a budget toggle in Discover to filter out items above a user-set limit.
- Skincare section: Our original proposal started as a skincare tracker, and even though we pivoted to makeup because of API limitations, the same core problems still apply, like figuring out what products fits the user needs and remembering what actually worked. In a future version, Henny’s Beauty could like to add a Skincare tab alongside the makeup features with its own quiz for things like skin type and concerns, plus a journal for routine tracking and combined with makeup looks. This would bring the idea back to our original concept and make the app more useful for the same audience without changing the overall app structure.