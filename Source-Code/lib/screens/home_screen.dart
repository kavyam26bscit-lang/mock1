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
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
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
              borderRadius: BorderRadius.circular(20),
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
                  'Explore causes, warning signs, and step-by-step safety plans for ${disasters.length} major disasters.',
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
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(Icons.flash_on, color: theme.colorScheme.onPrimaryContainer),
              ),
              title: const Text('Quick Reference', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('At-a-glance warning signs and immediate actions'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => QuickReferenceScreen(
                      bookmarkedIds: bookmarkedIds,
                      onToggleBookmark: onToggleBookmark,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(Icons.format_list_numbered, color: theme.colorScheme.onPrimaryContainer),
              ),
              title: const Text('Step-by-Step Response Guide', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('5-step emergency action plan from alert to recovery'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ResponseGuideScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.errorContainer,
                child: Icon(Icons.emergency, color: theme.colorScheme.onErrorContainer),
              ),
              title: const Text('Safety Instructions', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('How to respond during an active disaster'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const SafetyInstructionsScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFD95D39).withValues(alpha: 0.16),
                child: const Icon(Icons.landscape, color: Color(0xFFD95D39)),
              ),
              title: const Text('Landslide Awareness', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Causes, warning signs, and slope safety'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const LandslideAwarenessScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF0D9488).withValues(alpha: 0.16),
                child: const Icon(Icons.tsunami, color: Color(0xFF0D9488)),
              ),
              title: const Text('Tsunami Awareness', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Natural warning signs and high-ground safety'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const TsunamiAwarenessScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF2B6CB0).withValues(alpha: 0.16),
                child: const Icon(Icons.cyclone, color: Color(0xFF2B6CB0)),
              ),
              title: const Text('Cyclone Awareness', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Storm preparation, eye-of-storm safety, and recovery'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CycloneAwarenessScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFD95D39).withValues(alpha: 0.16),
                child: const Icon(Icons.waves, color: Color(0xFFD95D39)),
              ),
              title: const Text('Earthquake Awareness', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Simple explanation and Drop, Cover, Hold On'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const EarthquakeAwarenessScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFD95D39).withValues(alpha: 0.16),
                child: const Icon(Icons.landscape, color: Color(0xFFD95D39)),
              ),
              title: const Text('Landslide Awareness', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Causes, warning signs, and slope safety'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const LandslideAwarenessScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF0D9488).withValues(alpha: 0.16),
                child: const Icon(Icons.flood, color: Color(0xFF0D9488)),
              ),
              title: const Text('Flood Awareness', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Flood preparation, warning signs, and safety'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const FloodAwarenessScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.tertiaryContainer,
                child: Icon(Icons.compare_arrows, color: theme.colorScheme.onTertiaryContainer),
              ),
              title: const Text('Causes & Effects', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Learn what triggers disasters and their impacts'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CausesEffectsScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.secondaryContainer,
                child: Icon(Icons.health_and_safety, color: theme.colorScheme.onSecondaryContainer),
              ),
              title: const Text('72-Hour Emergency Kit', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Check your essential supplies and readiness'),
              trailing: const Icon(Icons.chevron_right),
              onTap: onOpenPreparedness,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Categories',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              TextButton(
                onPressed: onOpenEncyclopedia,
                child: const Text('View all'),
              ),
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
