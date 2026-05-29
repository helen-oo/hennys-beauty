import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/providers/user_provider.dart';
import 'package:hennys_beauty/providers/product_provider.dart';
import 'package:hennys_beauty/providers/routine_provider.dart';
import 'package:hennys_beauty/providers/journal_provider.dart';
import 'package:hennys_beauty/views/home_view.dart';
import 'package:hennys_beauty/views/quiz_view.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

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
          create: (_) => RoutineProvider()..loadRoutine(),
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
            : userProvider.profile == null ? const QuizView() : const HomeView(),
          );
        }
      )
    );
  }
}
