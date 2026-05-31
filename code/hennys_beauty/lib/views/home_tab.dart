import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hennys_beauty/l10n/app_localizations.dart';
import 'package:hennys_beauty/providers/user_provider.dart';
import 'package:hennys_beauty/providers/wishlist_provider.dart';
import 'package:hennys_beauty/providers/journal_provider.dart';
import 'package:hennys_beauty/theme.dart';

// The landing tab: greeting, quick stats, profile summary,
// and shortcut buttons to the other tabs.

class HomeTab extends StatelessWidget {
  // Called with a tab index to switch tabs in HomeView.
  final void Function(int) onNavigate;

  const HomeTab({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    // Switch language
    final l10n = AppLocalizations.of(context)!;
    // Get user data from providers.
    final profile = context.watch<UserProvider>().profile;
    final savedCount = context.watch<WishlistProvider>().wishlist.length;
    final journalCount = context.watch<JournalProvider>().entries.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.appTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // Greeting
          Text(l10n.homeWelcome, style: text.displayMedium),
          const SizedBox(height: 4),
          Text(
            l10n.homeSubtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.mutedInk,
            ),
          ),
          const SizedBox(height: 24),

          // Stat cards
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.favorite,
                    count: savedCount,
                    label: l10n.homeStatSaved,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.book,
                    count: journalCount,
                    label: l10n.homeStatJournal,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Profile summary
          Text(l10n.homeProfileTitle, style: text.headlineSmall),
          const SizedBox(height: 12),
          if (profile == null ||
              (profile.makeupCategories.isEmpty &&
                  profile.preferences.isEmpty))
            Text(
              l10n.homeProfileEmpty,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.mutedInk,
              ),
            )
          else ...[
            if (profile.makeupCategories.isNotEmpty) ...[
              Text(l10n.homeMakeupLabel,
                  style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: profile.makeupCategories
                    .map((c) => _SummaryChip(label: c))
                    .toList(),
              ),
              const SizedBox(height: 16),
            ],
            if (profile.preferences.isNotEmpty) ...[
              Text(l10n.homePreferencesLabel,
                  style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: profile.preferences
                    .map((p) => _SummaryChip(label: p))
                    .toList(),
              ),
            ],
          ],
          const SizedBox(height: 24),

          // Quick actions
          Text(l10n.homeQuickActions, style: text.headlineSmall),
          const SizedBox(height: 12),
          _ActionTile(
            icon: Icons.search,
            title: l10n.homeActionDiscoverTitle,
            subtitle: l10n.homeActionDiscoverSub,
            onTap: () => onNavigate(1),
          ),
          _ActionTile(
            icon: Icons.list,
            title: l10n.homeActionWishlistTitle,
            subtitle: l10n.homeActionWishlistSub(savedCount),
            onTap: () => onNavigate(2),
          ),
          _ActionTile(
            icon: Icons.book,
            title: l10n.homeActionJournalTitle,
            subtitle: l10n.homeActionJournalSub(journalCount),
            onTap: () => onNavigate(3),
          ),
          _ActionTile(
            icon: Icons.person,
            title: l10n.homeActionProfileTitle,
            subtitle: l10n.homeActionProfileSub,
            onTap: () => onNavigate(4),
          ),
        ],
      ),
    );
  }
}


// A soft lilac pill used for the profile summary tags (display only).
class _SummaryChip extends StatelessWidget {
  final String label;
  const _SummaryChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.lilacTint,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.plum,
          ),),
    );
  }
}


// A small card showing a count and a label.
class _StatCard extends StatelessWidget {
  final IconData icon;
  final int count;
  final String label;

  const _StatCard({
    required this.icon,
    required this.count,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: AppColors.plum, size: 28),
            const SizedBox(height: 8),
            Text(
              '$count',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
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
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.lilacTint,
          child: Icon(icon, color: AppColors.plum),
        ),
        title: Text(title,
            style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(subtitle,
            style: Theme.of(context).textTheme.bodySmall),
        trailing: const Icon(Icons.chevron_right, color: AppColors.mutedInk),
        onTap: onTap,
      ),
    );
  }
}