import 'package:material_ui/material_ui.dart';

class LandslideAwarenessScreen extends StatelessWidget {
  const LandslideAwarenessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const slideColor = Color(0xFFD95D39);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Landslide Awareness', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: slideColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: slideColor.withValues(alpha: 0.2),
                  child: const Icon(Icons.landscape, color: slideColor, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Landslide Awareness & Safety',
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Debris flows can move faster than 55 km/h (35 mph) with little warning.',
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
          _SectionHeader(title: 'Primary Causes', icon: Icons.bolt, color: slideColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Intense or prolonged rainfall saturating steep slopes and weakening soil.',
              'Earthquake shaking destabilizing hillsides and rock formations.',
              'Wildfires destroying deep root systems that normally hold soil together.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Warning Signs', icon: Icons.notifications_active, color: slideColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'New cracks in plaster, foundations, sidewalks, or paved roads on slopes.',
              'Tilting trees, utility poles, fences, or retaining walls.',
              'Sudden trickle or surge of muddy water from a hillside.',
              'Faint rumbling sound that grows louder as debris approaches.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Prevention & Slope Care', icon: Icons.shield_outlined, color: slideColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Plant deep-rooted native ground cover on slopes to help anchor soil.',
              'Keep hillside drainage channels, gutters, and culverts clear of leaves and debris.',
              'Avoid parking or camping at the base of steep slopes or in narrow drainage valleys.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Safety Instructions', icon: Icons.warning_amber_rounded, color: Color(0xFFDC2626)),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Evacuate immediately if you hear rumbling or see moving debris.',
              'Move perpendicular (sideways) out of the path of the slide—never run downhill.',
              'If escape is impossible, curl into a tight ball and protect your head.',
              'After: Stay away from the slide area; secondary slides often follow.',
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
