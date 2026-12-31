import 'package:material_ui/material_ui.dart';

import '../models/disaster.dart';
import '../widgets/disaster_card.dart';
import 'disaster_detail_screen.dart';

class SavedScreen extends StatelessWidget {
  final List<Disaster> savedDisasters;
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;
  final VoidCallback onBrowseAll;

  const SavedScreen({
    super.key,
    required this.savedDisasters,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
    required this.onBrowseAll,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Entries', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: savedDisasters.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bookmark_border, size: 56, color: theme.colorScheme.outline),
                    const SizedBox(height: 12),
                    Text('No saved disasters yet', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 6),
                    Text(
                      'Bookmark any disaster in the encyclopedia for quick offline reference.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: onBrowseAll,
                      icon: const Icon(Icons.menu_book),
                      label: const Text('Browse Encyclopedia'),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              itemCount: savedDisasters.length,
              itemBuilder: (context, index) {
                final disaster = savedDisasters[index];
                return DisasterCard(
                  disaster: disaster,
                  isBookmarked: bookmarkedIds.contains(disaster.id),
                  onToggleBookmark: () => onToggleBookmark(disaster.id),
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
                );
              },
            ),
    );
  }
}
