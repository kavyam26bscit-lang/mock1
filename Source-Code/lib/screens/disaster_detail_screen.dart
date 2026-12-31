import 'package:material_ui/material_ui.dart';

import '../models/disaster.dart';

class DisasterDetailScreen extends StatefulWidget {
  final Disaster disaster;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;

  const DisasterDetailScreen({
    super.key,
    required this.disaster,
    required this.isBookmarked,
    required this.onToggleBookmark,
  });

  @override
  State<DisasterDetailScreen> createState() => _DisasterDetailScreenState();
}

class _DisasterDetailScreenState extends State<DisasterDetailScreen> {
  late bool _bookmarked;
  int _phaseIndex = 0; // 0: Before, 1: During, 2: After

  @override
  void initState() {
    super.initState();
    _bookmarked = widget.isBookmarked;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final d = widget.disaster;
    final catColor = d.category.color;

    final phaseSteps = switch (_phaseIndex) {
      0 => d.beforeSteps,
      1 => d.duringSteps,
      _ => d.afterSteps,
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(d.name),
        actions: [
          IconButton(
            icon: Icon(_bookmarked ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () {
              setState(() => _bookmarked = !_bookmarked);
              widget.onToggleBookmark();
            },
            tooltip: _bookmarked ? 'Remove bookmark' : 'Bookmark',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: catColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: catColor.withValues(alpha: 0.2),
                      child: Icon(d.icon, color: catColor, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d.category.label.toUpperCase(),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: catColor,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            d.name,
                            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(d.subtitle, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 12),
                Chip(
                  avatar: Icon(Icons.speed, size: 16, color: catColor),
                  label: Text('Scale: ${d.severityScale}', style: theme.textTheme.labelMedium),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _SectionTitle(title: 'Overview', icon: Icons.info_outline),
          const SizedBox(height: 6),
          Text(d.summary, style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
          const SizedBox(height: 18),
          _SectionTitle(title: 'Primary Causes', icon: Icons.bolt),
          const SizedBox(height: 6),
          ...d.causes.map((c) => _BulletItem(text: c)),
          const SizedBox(height: 18),
          _SectionTitle(title: 'Warning Signs', icon: Icons.warning_amber_rounded),
          const SizedBox(height: 6),
          ...d.warningSigns.map((w) => _BulletItem(text: w, icon: Icons.notifications_active_outlined)),
          const SizedBox(height: 20),
          _SectionTitle(title: 'Safety & Action Plan', icon: Icons.shield_outlined),
          const SizedBox(height: 10),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('Before')),
              ButtonSegment(value: 1, label: Text('During')),
              ButtonSegment(value: 2, label: Text('After')),
            ],
            selected: {_phaseIndex},
            onSelectionChanged: (sel) => setState(() => _phaseIndex = sel.first),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: phaseSteps
                    .asMap()
                    .entries
                    .map(
                      (entry) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: catColor.withValues(alpha: 0.16),
                              child: Text(
                                '${entry.key + 1}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: catColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(child: Text(entry.value, style: theme.textTheme.bodyMedium)),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 18),
          _SectionTitle(title: 'Key Facts', icon: Icons.lightbulb_outline),
          const SizedBox(height: 6),
          ...d.keyFacts.map((f) => _BulletItem(text: f, icon: Icons.check_circle_outline)),
          const SizedBox(height: 18),
          _SectionTitle(title: 'Notable Historical Events', icon: Icons.history_edu),
          const SizedBox(height: 8),
          ...d.historicalEvents.map(
            (e) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            e.title,
                            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Text(
                          e.year,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: catColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      e.location,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(e.impact, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;

  const _SectionTitle({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}

class _BulletItem extends StatelessWidget {
  final String text;
  final IconData icon;

  const _BulletItem({required this.text, this.icon = Icons.arrow_right});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
