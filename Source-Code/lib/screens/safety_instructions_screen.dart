import 'package:material_ui/material_ui.dart';

import '../data/disasters_data.dart';
import '../models/disaster.dart';

class SafetyInstructionsScreen extends StatelessWidget {
  const SafetyInstructionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Safety Instructions', style: TextStyle(fontWeight: FontWeight.w800)),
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
                      Icon(Icons.emergency, color: theme.colorScheme.onErrorContainer),
                      const SizedBox(width: 8),
                      Text(
                        'During a Disaster: Core Rules',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onErrorContainer,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '1. Stay calm and act immediately—do not wait for visual confirmation.\n'
                    '2. Protect your head, neck, and airway first.\n'
                    '3. Follow official evacuation orders and emergency broadcasts.\n'
                    '4. Never walk or drive through floodwaters or near downed power lines.',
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
            'Quick Do & Don\'t',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 18),
                            const SizedBox(width: 6),
                            Text('DO', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        const Text('• Follow official alerts\n• Protect head & airway\n• Move to high ground', style: TextStyle(fontSize: 12, height: 1.4)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.cancel, color: Color(0xFFDC2626), size: 18),
                            const SizedBox(width: 6),
                            Text('DON\'T', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        const Text('• Drive in floodwater\n• Touch downed wires\n• Wait for visual proof', style: TextStyle(fontSize: 12, height: 1.4)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Most Important Safety Steps',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const _CriticalStepCard(
            stepNumber: '1',
            title: 'Decide: Evacuate or Shelter in Place',
            detail:
                'Leave immediately if ordered or threatened by fire, tsunami, or flood. Shelter in an interior, lowest-floor room for tornadoes or severe storms.',
            icon: Icons.directions_run,
          ),
          const _CriticalStepCard(
            stepNumber: '2',
            title: 'Protect Your Head, Neck & Airway',
            detail:
                'Drop, Cover, and Hold On during shaking. Cover your nose and mouth with an N95 mask or damp cloth if smoke, ash, or dust is present.',
            icon: Icons.masks,
          ),
          const _CriticalStepCard(
            stepNumber: '3',
            title: 'Avoid Secondary Hazards',
            detail:
                'Never walk or drive through floodwaters, stay away from downed power lines, and shut off gas mains only if you smell a leak or hear hissing.',
            icon: Icons.warning_amber_rounded,
          ),
          const _CriticalStepCard(
            stepNumber: '4',
            title: 'Communicate & Signal Smartly',
            detail:
                'Send text messages instead of voice calls to keep networks open, use a whistle or flashlight to signal rescuers, and monitor official alerts.',
            icon: Icons.cell_tower,
          ),
          const _CriticalStepCard(
            stepNumber: '5',
            title: 'Check on Vulnerable Neighbors & Pets',
            detail:
                'Assist children, elderly neighbors, and people with mobility needs if safe to do so, and bring pets indoors or into carriers before evacuating.',
            icon: Icons.pets,
          ),
          const SizedBox(height: 18),
          Text(
            'Response by Disaster Type',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ...disastersData.map((disaster) {
            final catColor = disaster.category.color;
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ExpansionTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: catColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(disaster.icon, color: catColor, size: 22),
                ),
                title: Text(
                  disaster.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  '${disaster.duringSteps.length} immediate actions',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                children: disaster.duringSteps
                    .asMap()
                    .entries
                    .map(
                      (entry) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 11,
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
                            Expanded(
                              child: Text(entry.value, style: theme.textTheme.bodyMedium),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _CriticalStepCard extends StatelessWidget {
  final String stepNumber;
  final String title;
  final String detail;
  final IconData icon;

  const _CriticalStepCard({
    required this.stepNumber,
    required this.title,
    required this.detail,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: theme.colorScheme.error.withValues(alpha: 0.14),
              child: Text(
                stepNumber,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.error,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, size: 18, color: theme.colorScheme.error),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          title,
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    detail,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
