import 'package:material_ui/material_ui.dart';

import '../models/disaster.dart';
import '../widgets/disaster_card.dart';
import 'category_guide_screen.dart';
import 'disaster_detail_screen.dart';

class EncyclopediaScreen extends StatefulWidget {
  final List<Disaster> disasters;
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;

  const EncyclopediaScreen({
    super.key,
    required this.disasters,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
  });

  @override
  State<EncyclopediaScreen> createState() => _EncyclopediaScreenState();
}

class _EncyclopediaScreenState extends State<EncyclopediaScreen> {
  String _query = '';
  DisasterCategory? _selectedCategory;

  String _categorySummary(DisasterCategory cat) {
    switch (cat) {
      case DisasterCategory.geological:
        return 'Earthquakes, volcanoes, and landslides driven by Earth\'s crust.';
      case DisasterCategory.meteorological:
        return 'Hurricanes, tornadoes, and severe atmospheric storms.';
      case DisasterCategory.hydrological:
        return 'Floods and tsunamis caused by water movement or displacement.';
      case DisasterCategory.climatological:
        return 'Wildfires and droughts shaped by heat and rainfall deficits.';
      case DisasterCategory.biological:
        return 'Pandemics and biohazards involving infectious pathogens.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final showTopics = _query.trim().isEmpty && _selectedCategory == null;
    final filtered = widget.disasters.where((d) {
      final matchesCategory = _selectedCategory == null || d.category == _selectedCategory;
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.subtitle.toLowerCase().contains(q) ||
          d.category.label.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Disastera', style: TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: SearchBar(
              hintText: 'Search disasters, causes, or categories...',
              leading: const Icon(Icons.search),
              elevation: const WidgetStatePropertyAll(0),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('All'),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ...DisasterCategory.values.map((cat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      avatar: Icon(cat.icon, size: 16, color: cat.color),
                      label: Text(cat.label),
                      selected: _selectedCategory == cat,
                      onSelected: (_) => setState(() {
                        _selectedCategory = _selectedCategory == cat ? null : cat;
                      }),
                    ),
                  );
                }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Row(
              children: [
                Text(
                  '${filtered.length} ${filtered.length == 1 ? 'entry' : 'entries'}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_off, size: 48, color: theme.colorScheme.outline),
                        const SizedBox(height: 12),
                        Text('No matching disasters found', style: theme.textTheme.titleMedium),
                      ],
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    children: [
                      if (showTopics) ...[
                        Text(
                          'Topics',
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 8),
                        ...DisasterCategory.values.map((cat) {
                          final count = widget.disasters.where((d) => d.category == cat).length;
                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              leading: CircleAvatar(
                                backgroundColor: cat.color.withValues(alpha: 0.14),
                                child: Icon(cat.icon, color: cat.color),
                              ),
                              title: Text(
                                '${cat.label} ($count)',
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                              subtitle: Text(_categorySummary(cat)),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => CategoryGuideScreen(
                                      category: cat,
                                      disasters: widget.disasters,
                                      bookmarkedIds: widget.bookmarkedIds,
                                      onToggleBookmark: widget.onToggleBookmark,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        }),
                        const SizedBox(height: 12),
                        Text(
                          'All Entries by Category',
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 8),
                        ...DisasterCategory.values.expand((cat) {
                          final catDisasters = filtered.where((d) => d.category == cat).toList();
                          if (catDisasters.isEmpty) return const <Widget>[];
                          return [
                            Padding(
                              padding: const EdgeInsets.only(top: 8, bottom: 6),
                              child: Row(
                                children: [
                                  Icon(cat.icon, size: 18, color: cat.color),
                                  const SizedBox(width: 6),
                                  Text(
                                    cat.label,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      color: cat.color,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ...catDisasters.map(
                              (disaster) => DisasterCard(
                                disaster: disaster,
                                isBookmarked: widget.bookmarkedIds.contains(disaster.id),
                                onToggleBookmark: () => widget.onToggleBookmark(disaster.id),
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => DisasterDetailScreen(
                                        disaster: disaster,
                                        isBookmarked: widget.bookmarkedIds.contains(disaster.id),
                                        onToggleBookmark: () => widget.onToggleBookmark(disaster.id),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ];
                        }),
                      ] else
                        ...filtered.map(
                          (disaster) => DisasterCard(
                            disaster: disaster,
                            isBookmarked: widget.bookmarkedIds.contains(disaster.id),
                            onToggleBookmark: () => widget.onToggleBookmark(disaster.id),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => DisasterDetailScreen(
                                    disaster: disaster,
                                    isBookmarked: widget.bookmarkedIds.contains(disaster.id),
                                    onToggleBookmark: () => widget.onToggleBookmark(disaster.id),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
