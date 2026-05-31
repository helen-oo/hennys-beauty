# Data Design and Data Flow

## Data Design

The app includes four model classes. Three of them (`UserProfile`, `WishlistEntry`, and `JournalEntry`) are saved locally as JSON files on the user’s device so the data can stay between app launches. The fourth model is `Product` and only loaded temporarily from the Makeup API while the app is running and is not stored on the device.

### `UserProfile`
This class stores the user’s quiz answers and the app language they prefer. This object is first created after the user finishes the quiz when opening the app for the first time, and it gets updated whenever they change their profile chips or switch the language in the Profile tab.

### `WishlistEntry`
This class represents one saved makeup product in the user’s wishlist. A new entry is created whenever the user swipes right on a product in the Discover tab. When the user taps “I have this product” in the wishlist, the owned value changes to true. After that, the product will appear in the “My Makeup” selection list inside the Journal tab.

### `JournalEntry`
This class represents one saved makeup look in the Journal tab. A new entry is created whenever the user fills out the journal form and taps the Save button. It stores information such as the date the entry was created, the user’s rating for their look, optional notes, a photo path if a picture was taken, and the list of makeup products the user wore that day.

### `Product`
This class represents one makeup product loaded from the Makeup API. The object only exists temporarily while the app is running and is never saved directly to local storage. When the user swipes right on a product in the Discover tab, the important product information gets copied into a new WishlistEntry, which is the object that actually gets stored on the device.

### Serialization
Three out of the four model classes use the json_serializable package to automatically generate matching fromJson and toJson methods. The generated code is stored in separate *.g.dart files beside each model class, and these files are regenerated with dart run build_runner build whenever the model structure changes.


## Data Flow

The app uses the provider package for state management, which is built on top of Flutter’s InheritedWidget system. In main.dart, four different ChangeNotifier providers are connected near the top of the widget tree, and each one handles a separate part of the app. UserProvider manages the user profile and app language, WishlistProvider handles saved makeup products along with the undo/redo history, JournalProvider manages journal entries, and ProductProvider stores the latest products shown in the Discover tab.

### Loading data on startup
When the app starts, each provider runs its own load method to read data from local storage. During this loading time, an isLoading flag stays true, and the getters just return empty lists for safety, so the UI doesn’t crash or show wrong data. After everything is loaded from disk, the flag changes to false and notifyListeners() gets called, which updates the UI and shows the real data.

### How views read from providers
Views use a few different patterns depending on what they need. context.watch is used inside build when the widget should automatically rebuild whenever the provider changes. Consumer is used when only a small part of the UI needs to update, so it avoids rebuilding the whole screen. context.read is used in callbacks like onPressed, where the widget just needs to call a provider method but doesn’t need to listen for future updates.

### How changes propagate
When something changes in the app, the provider updates its internal state and saves the data to disk if needed using StorageService. After that, it calls `notifyListeners()` which triggers all widgets that are watching that provider to rebuild automatically with the updated data. For example, when the user changes the language in the Profile tab, UserProvider updates the locale, saves the updated profile, and notifies listeners. The root `Consumer<UserProvider>` around MaterialApp then rebuilds, MaterialApp receives the new locale, and every widget that depends on localization or date formatting updates to Spanish.