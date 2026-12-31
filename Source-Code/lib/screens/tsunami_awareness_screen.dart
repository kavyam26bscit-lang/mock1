import 'package:material_ui/material_ui.dart';

class TsunamiAwarenessScreen extends StatelessWidget {
  const TsunamiAwarenessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const tsunamiColor = Color(0xFF0D9488);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tsunami Awareness', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: tsunamiColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: tsunamiColor.withValues(alpha: 0.2),
                  child: const Icon(Icons.tsunami, color: tsunamiColor, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tsunami Awareness & Safety',
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Tsunamis travel across oceans at jetliner speeds and arrive as a series of dangerous waves.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _SectionHeader(title: 'Natural Warning Signs', icon: Icons.notifications_active, color: tsunamiColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Strong or long-lasting earthquake shaking near the coast.',
              'Sudden, unusual pullback of ocean water exposing the seafloor.',
              'A loud roaring sound coming from the ocean.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Immediate Safety Steps (During)', icon: Icons.warning_amber_rounded, color: Color(0xFFDC2626)),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Move immediately to high ground (at least 30 m / 100 ft elevation) or far inland—do not wait for an official siren.',
              'Never go to the beach to watch a receding ocean; the wave can arrive within minutes.',
              'If caught in tsunami water, grab onto a floating object and let the current carry you.',
              'If you cannot reach high ground, go to the 3rd floor or higher of a sturdy concrete building.',
              'Evacuate on foot if roads are jammed; if on a boat at sea, stay in deep water—do not return to harbor.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Before & After a Tsunami', icon: Icons.shield_outlined, color: tsunamiColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Before: Learn your local tsunami evacuation zones and practice walking routes to high ground.',
              'After: Stay on high ground until authorities issue an official all-clear—subsequent waves can arrive hours apart.',
              'After: Avoid floodwaters, damaged buildings, and downed power lines.',
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const _SectionHeader({required this.title, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final List<String> items;

  const _InfoCard({required this.items});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: items
              .map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check_circle_outline, size: 18, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                      Expanded(child: Text(item, style: theme.textTheme.bodyMedium)),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
