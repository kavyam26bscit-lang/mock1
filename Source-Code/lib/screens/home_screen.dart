import 'package:material_ui/material_ui.dart';

import '../models/disaster.dart';
import 'category_guide_screen.dart';
import 'causes_effects_screen.dart';
import 'cyclone_awareness_screen.dart';
import 'disaster_detail_screen.dart';
import 'earthquake_awareness_screen.dart';
import 'flood_awareness_screen.dart';
import 'landslide_awareness_screen.dart';
import 'quick_reference_screen.dart';
import 'response_guide_screen.dart';
import 'safety_instructions_screen.dart';
import 'tsunami_awareness_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Disaster> disasters;
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;
  final VoidCallback onOpenEncyclopedia;
  final VoidCallback onOpenPreparedness;

  const HomeScreen({
    super.key,
    required this.disasters,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
    required this.onOpenEncyclopedia,
    required this.onOpenPreparedness,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final featured = disasters.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Disastera', style: TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primary,
                  theme.colorScheme.primary.withValues(alpha: 0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Stay Informed. Stay Safe.',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Your pocket encyclopedia for ${disasters.length} major disasters, preparation checklists, and emergency response.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.tonalIcon(
                  onPressed: onOpenEncyclopedia,
                  icon: const Icon(Icons.search),
                  label: const Text('Search Encyclopedia'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Quick Actions',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _QuickActionTile(
                  icon: Icons.flash_on,
                  label: 'Quick Reference',
                  color: const Color(0xFFB91C1C),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => QuickReferenceScreen(
                        bookmarkedIds: bookmarkedIds,
                        onToggleBookmark: onToggleBookmark,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickActionTile(
                  icon: Icons.emergency,
                  label: 'Safety Rules',
                  color: const Color(0xFFD95D39),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const SafetyInstructionsScreen()),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _QuickActionTile(
                  icon: Icons.format_list_numbered,
                  label: 'Response Guide',
                  color: const Color(0xFF2B6CB0),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const ResponseGuideScreen()),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickActionTile(
                  icon: Icons.health_and_safety,
                  label: '72-Hr Kit',
                  color: const Color(0xFF0D9488),
                  onTap: onOpenPreparedness,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Categories',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              TextButton(onPressed: onOpenEncyclopedia, child: const Text('View all')),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 96,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: DisasterCategory.values.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final cat = DisasterCategory.values[index];
                final count = disasters.where((d) => d.category == cat).length;
                return SizedBox(
                  width: 128,
                  child: Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => CategoryGuideScreen(
                              category: cat,
                              disasters: disasters,
                              bookmarkedIds: bookmarkedIds,
                              onToggleBookmark: onToggleBookmark,
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(cat.icon, color: cat.color, size: 24),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cat.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  '$count ${count == 1 ? 'entry' : 'entries'}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Hazard Awareness',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                avatar: const Icon(Icons.flood, size: 18, color: Color(0xFF0D9488)),
                label: const Text('Flood'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const FloodAwarenessScreen()),
                ),
              ),
              ActionChip(
                avatar: const Icon(Icons.waves, size: 18, color: Color(0xFFD95D39)),
                label: const Text('Earthquake'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const EarthquakeAwarenessScreen()),
                ),
              ),
              ActionChip(
                avatar: const Icon(Icons.cyclone, size: 18, color: Color(0xFF2B6CB0)),
                label: const Text('Cyclone'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const CycloneAwarenessScreen()),
                ),
              ),
              ActionChip(
                avatar: const Icon(Icons.tsunami, size: 18, color: Color(0xFF0D9488)),
                label: const Text('Tsunami'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const TsunamiAwarenessScreen()),
                ),
              ),
              ActionChip(
                avatar: const Icon(Icons.landscape, size: 18, color: Color(0xFFD95D39)),
                label: const Text('Landslide'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const LandslideAwarenessScreen()),
                ),
              ),
              ActionChip(
                avatar: const Icon(Icons.compare_arrows, size: 18, color: Color(0xFF7C3AED)),
                label: const Text('Causes & Effects'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const CausesEffectsScreen()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Featured Guides',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ...featured.map((disaster) {
            final catColor = disaster.category.color;
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: catColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(disaster.icon, color: catColor),
                ),
                title: Text(disaster.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(disaster.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => DisasterDetailScreen(
                        disaster: disaster,
                        isBookmarked: bookmarkedIds.contains(disaster.id),
                        onToggleBookmark: () => onToggleBookmark(disaster.id),
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
