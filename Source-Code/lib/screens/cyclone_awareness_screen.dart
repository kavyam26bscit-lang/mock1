import 'package:material_ui/material_ui.dart';

class CycloneAwarenessScreen extends StatelessWidget {
  const CycloneAwarenessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const cycloneColor = Color(0xFF2B6CB0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cyclone Awareness', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: cycloneColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: cycloneColor.withValues(alpha: 0.2),
                  child: const Icon(Icons.cyclone, color: cycloneColor, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cyclone Awareness & Response',
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Cyclones bring extreme winds, torrential rain, and life-threatening coastal storm surges.',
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
          _SectionHeader(title: 'Before a Cyclone (Preparation)', icon: Icons.shield_outlined, color: cycloneColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Close storm shutters or board up windows; secure loose outdoor furniture and bins.',
              'Stock 3–7 days of drinking water, non-perishable food, and essential medications.',
              'Fuel vehicles, charge power banks, and know your local evacuation zone.',
              'Trim dead tree branches near your roof and clear storm drains.',
              'Fill clean containers with extra water for sanitation and set your fridge to its coldest setting.',
              'Store IDs, insurance papers, and cash in a waterproof grab-and-go bag.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'During a Cyclone (Response)', icon: Icons.warning_amber_rounded, color: Color(0xFFDC2626)),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Evacuate immediately if ordered by local authorities—do not wait.',
              'Stay indoors away from windows and glass doors; shelter in an interior room.',
              'Never go outside during the calm "eye" of the storm—violent winds will return from the opposite direction.',
              'Unplug non-essential appliances and monitor battery-powered emergency radio.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'After a Cyclone (Recovery)', icon: Icons.health_and_safety_outlined, color: cycloneColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Wait for an official all-clear before leaving your shelter.',
              'Avoid driving through flooded roads and stay clear of downed power lines.',
              'Never run portable generators indoors or near windows (carbon monoxide hazard).',
              'Document property damage with photos before starting cleanup.',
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
