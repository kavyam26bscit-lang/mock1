import 'package:material_ui/material_ui.dart';

class EarthquakeAwarenessScreen extends StatelessWidget {
  const EarthquakeAwarenessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const quakeColor = Color(0xFFD95D39);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Earthquake Awareness', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: quakeColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: quakeColor.withValues(alpha: 0.2),
                  child: const Icon(Icons.waves, color: quakeColor, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Earthquake Awareness & Safety',
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Earthquakes strike without warning. Knowing Drop, Cover, and Hold On saves lives.',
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
          _SectionHeader(title: 'Simple Explanation', icon: Icons.lightbulb_outline, color: quakeColor),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                'The Earth\'s outer shell is made of giant rock puzzle pieces called tectonic plates. When two plates grind together and get stuck, pressure builds up—like bending a wooden ruler until it suddenly snaps. That sudden snap releases energy waves that shake the ground.',
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'During an Earthquake: Drop, Cover, Hold On', icon: Icons.warning_amber_rounded, color: Color(0xFFDC2626)),
          const SizedBox(height: 8),
          const _StepCard(
            items: [
              'DROP onto your hands and knees immediately before shaking knocks you down.',
              'COVER your head and neck under a sturdy desk or table, away from windows and glass.',
              'HOLD ON to your shelter until the shaking stops completely.',
              'Outdoors: Move to an open area away from buildings, trees, streetlights, and power lines.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Safety by Location', icon: Icons.place_outlined, color: quakeColor),
          const SizedBox(height: 8),
          const _StepCard(
            items: [
              'In Bed: Stay in bed, curl up, and cover your head and neck with a pillow.',
              'In a Vehicle: Pull over safely away from bridges, overpasses, and power lines; stay inside.',
              'In a Store or Crowd: Move away from display shelves and glass; Drop, Cover, and Hold On.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Before an Earthquake (Preparation)', icon: Icons.shield_outlined, color: quakeColor),
          const SizedBox(height: 8),
          const _StepCard(
            items: [
              'Anchor tall bookshelves, TVs, and water heaters to wall studs.',
              'Identify safe spots in every room (under sturdy tables or against interior walls).',
              'Keep sturdy shoes and a flashlight beside your bed in case glass breaks at night.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'After an Earthquake (Recovery)', icon: Icons.health_and_safety_outlined, color: quakeColor),
          const SizedBox(height: 8),
          const _StepCard(
            items: [
              'Expect aftershocks and be ready to Drop, Cover, and Hold On again.',
              'Check for gas leaks (smell of rotten eggs), electrical sparks, and structural cracks.',
              'Use text messages instead of voice calls so emergency lines stay open.',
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

class _StepCard extends StatelessWidget {
  final List<String> items;

  const _StepCard({required this.items});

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
