import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/providers/user_provider.dart';
import 'package:hennys_beauty/providers/product_provider.dart';
import 'package:hennys_beauty/providers/wishlist_provider.dart';
import 'package:hennys_beauty/providers/journal_provider.dart';
import 'package:hennys_beauty/views/home_view.dart';
import 'package:hennys_beauty/views/quiz_view.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';

// Sets up the four ChangeNotifier providers via MultiProvider

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

// Root widget of the app. Wraps MaterialApp with the active locale from
// UserProvider so language changes propagate to every localized widget.
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserProvider()..loadProfile(),
        ),
        ChangeNotifierProvider(
          create: (_) => WishlistProvider()..loadWishlist(),
        ),
        ChangeNotifierProvider(
          create: (_) => JournalProvider()..loadEntries(),
        ),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(),
        ),
      ],
      child: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          return MaterialApp(
            title: "Henny's Beauty",
            debugShowCheckedModeBanner: false,
            locale: userProvider.locale,
            supportedLocales: const [
              Locale('en'),
              Locale('es'),
            ],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF7F77DD),
              ),
              useMaterial3: true,
            ),
            home: userProvider.isLoading ? const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            )
            : userProvider.profile == null
                  ? const QuizView()
                  : const HomeView(),
          );
        }
      )
    );
  }
}
