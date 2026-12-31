import 'package:material_ui/material_ui.dart';

import '../data/disasters_data.dart';
import '../models/disaster.dart';
import 'disaster_detail_screen.dart';

class QuickReferenceScreen extends StatelessWidget {
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;

  const QuickReferenceScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Reference', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Card(
            color: theme.colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.flash_on, color: theme.colorScheme.onErrorContainer),
                      const SizedBox(width: 8),
                      Text(
                        'Universal Emergency Rules',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onErrorContainer,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Call local emergency services (911 / 112 / 108) for life-threatening danger.\n'
                    '• Earthquake: Drop, Cover, and Hold On.\n'
                    '• Flood: Turn Around, Don\'t Drown.\n'
                    '• Tsunami: Move to high ground immediately.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onErrorContainer,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Disaster Cheat Sheet',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ...disastersData.map((disaster) {
            final catColor = disaster.category.color;
            final topWarning = disaster.warningSigns.isNotEmpty ? disaster.warningSigns.first : 'Official alert';
            final topAction = disaster.duringSteps.isNotEmpty ? disaster.duringSteps.first : 'Follow local guidance';

            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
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
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(disaster.icon, color: catColor, size: 22),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              disaster.name,
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          const Icon(Icons.chevron_right, size: 20),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Warning: $topWarning',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Action: $topAction',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
