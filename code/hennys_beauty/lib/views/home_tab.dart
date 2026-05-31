import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';
import 'package:hennys_beauty/providers/user_provider.dart';
import 'package:hennys_beauty/providers/wishlist_provider.dart';
import 'package:hennys_beauty/providers/journal_provider.dart';

// The landing tab: greeting, quick stats, profile summary,
// and shortcut buttons to the other tabs.

class HomeTab extends StatelessWidget {
  // Called with a tab index to switch tabs in HomeView.
  final void Function(int) onNavigate;

  const HomeTab({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    // A soft purple color for accents.
    const purple = Color(0xFF7F77DD);
    // Switch language
    final l10n = AppLocalizations.of(context)!;
    // Get user data from providers.
    final profile = context.watch<UserProvider>().profile;
    final savedCount = context.watch<WishlistProvider>().wishlist.length;
    final journalCount = context.watch<JournalProvider>().entries.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.appTitle),
        backgroundColor: purple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // Greeting
          Text(
            l10n.homeWelcome,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.homeSubtitle,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Stat cards
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.favorite,
                  count: savedCount,
                  label: l10n.homeStatSaved,
                  color: purple,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.book,
                  count: journalCount,
                  label: l10n.homeStatJournal,
                  color: purple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Profile summary
          Text(
            l10n.homeProfileTitle,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          if (profile == null ||
              (profile.makeupCategories.isEmpty &&
                  profile.preferences.isEmpty))
            Text(
              l10n.homeProfileEmpty,
              style: TextStyle(color: Colors.grey.shade600),
            )
          else ...[
            if (profile.makeupCategories.isNotEmpty) ...[
              Text(l10n.homeMakeupLabel,
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: profile.makeupCategories
                    .map((c) => Chip(
                          label: Text(c),
                          backgroundColor: purple.withValues(alpha: 0.1),
                          labelStyle: const TextStyle(color: purple),
                          side: BorderSide.none,
                        ))
                    .toList(),
              ),
              const SizedBox(height: 16),
            ],
            if (profile.preferences.isNotEmpty) ...[
              Text(l10n.homePreferencesLabel,
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: profile.preferences
                    .map((p) => Chip(
                          label: Text(p),
                          backgroundColor: purple.withValues(alpha: 0.1),
                          labelStyle: const TextStyle(color: purple),
                          side: BorderSide.none,
                        ))
                    .toList(),
              ),
            ],
          ],
          const SizedBox(height: 24),

          // Quick actions
          Text(
            l10n.homeQuickActions,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _ActionTile(
            icon: Icons.search,
            title: l10n.homeActionDiscoverTitle,
            subtitle: l10n.homeActionDiscoverSub,
            color: purple,
            onTap: () => onNavigate(1),
          ),
          _ActionTile(
            icon: Icons.list,
            title: l10n.homeActionWishlistTitle,
            subtitle: l10n.homeActionWishlistSub(savedCount),
            color: purple,
            onTap: () => onNavigate(2),
          ),
          _ActionTile(
            icon: Icons.book,
            title: l10n.homeActionJournalTitle,
            subtitle: l10n.homeActionJournalSub(journalCount),
            color: purple,
            onTap: () => onNavigate(3),
          ),
          _ActionTile(
            icon: Icons.person,
            title: l10n.homeActionProfileTitle,
            subtitle: l10n.homeActionProfileSub,
            color: purple,
            onTap: () => onNavigate(4),
          ),
        ],
      ),
    );
  }
}


// A small card showing a count and a label.
class _StatCard extends StatelessWidget {
  final IconData icon;
  final int count;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.count,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              '$count',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}


// A tappable row that jumps to another tab.
class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}