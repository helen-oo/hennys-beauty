import 'package:flutter/material.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';
import 'package:hennys_beauty/views/discover_view.dart';
import 'package:hennys_beauty/views/home_tab.dart';
import 'package:hennys_beauty/views/journal_view.dart';
import 'package:hennys_beauty/views/profile_view.dart';
import 'package:hennys_beauty/views/wishlist_view.dart';

// The main shell of the app after the quiz. Hosts the bottom NavigationBar
// and switches between the five tab views.
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _index = 0;

  // Views for each tab in the bottom navigation bar.
  // Initialized in initState so _navigate (an instance method) can be
  // passed to HomeTab — instance methods can't be used in field initializers.
  late List<Widget> _views;

  @override
  void initState() {
    super.initState();
    // Views for each tab in the bottom navigation bar.
    _views = [
      HomeTab(onNavigate: _navigate),
      const DiscoverView(),
      const WishlistView(),
      const JournalView(),
      const ProfileView(),
    ];
  }


  // Switches to the tab at the given index.
  void _navigate(int index) {
    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _views[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _navigate,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: AppLocalizations.of(context)!.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.search_outlined),
            selectedIcon: const Icon(Icons.search),
            label: AppLocalizations.of(context)!.navDiscover,
          ),
          NavigationDestination(
            icon: const Icon(Icons.list_outlined),
            selectedIcon: const Icon(Icons.list),
            label: AppLocalizations.of(context)!.navRoutine,
          ),
          NavigationDestination(
            icon: const Icon(Icons.book_outlined),
            selectedIcon: const Icon(Icons.book),
            label: AppLocalizations.of(context)!.navJournal,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outlined),
            selectedIcon: const Icon(Icons.person),
            label: AppLocalizations.of(context)!.navProfile,
          ),
        ],
      ),
    );
  }
}