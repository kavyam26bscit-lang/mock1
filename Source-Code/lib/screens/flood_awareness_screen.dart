import 'package:material_ui/material_ui.dart';

class FloodAwarenessScreen extends StatelessWidget {
  const FloodAwarenessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const floodColor = Color(0xFF0D9488);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flood Awareness', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: floodColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: floodColor.withValues(alpha: 0.2),
                  child: const Icon(Icons.flood, color: floodColor, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flood Awareness & Safety',
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Flash floods can develop in minutes. Know the signs, prepare early, and never enter moving water.',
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
          _SectionHeader(title: 'Warning Signs & Alerts', icon: Icons.notifications_active, color: floodColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Flood Watch: Conditions are favorable for flooding—stay alert and prepare to move.',
              'Flood / Flash Flood Warning: Flooding is imminent or occurring—move to higher ground immediately.',
              'Rapidly rising creeks, muddy runoff, or intense upstream rainfall.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Before a Flood (Preparation)', icon: Icons.shield_outlined, color: floodColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Check if your home or workplace is in a flood-prone zone.',
              'Store important documents, medications, and electronics in waterproof pouches.',
              'Keep a 72-hour emergency kit, flashlight, and charged power bank ready.',
              'Plan evacuation routes that avoid low-lying roads and underpasses.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'During a Flood (Safety)', icon: Icons.warning_amber_rounded, color: Color(0xFFDC2626)),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Turn Around, Don\'t Drown: Never walk, swim, or drive through floodwaters.',
              'Just 15 cm (6 inches) of moving water can knock an adult down; 30 cm (12 inches) can float a car.',
              'Move immediately to higher ground or an upper floor if trapped.',
              'Stay away from bridges over fast-moving water and downed power lines.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'Quick Flood Safety Tips', icon: Icons.tips_and_updates, color: floodColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Never park or shelter in underground garages or basements during a flood warning.',
              'Turn off main electricity at the breaker only if you can do so safely without standing in water.',
              'Keep your emergency go-bag, phone, and shoes on the highest floor of your home.',
            ],
          ),
          const SizedBox(height: 16),
          _SectionHeader(title: 'After a Flood (Recovery)', icon: Icons.health_and_safety_outlined, color: floodColor),
          const SizedBox(height: 8),
          const _InfoCard(
            items: [
              'Do not return home until authorities declare the area safe.',
              'Avoid standing floodwater, which may contain sewage, chemicals, or sharp debris.',
              'Boil tap water until local officials confirm the water supply is safe.',
              'Dry and disinfect wet areas promptly to prevent mold growth.',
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
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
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
