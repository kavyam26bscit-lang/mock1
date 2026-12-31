import 'package:material_ui/material_ui.dart';

class _ResponseStep {
  final String number;
  final String title;
  final String summary;
  final List<String> actions;
  final IconData icon;

  const _ResponseStep({
    required this.number,
    required this.title,
    required this.summary,
    required this.actions,
    required this.icon,
  });
}

const List<_ResponseStep> _responseSteps = [
  _ResponseStep(
    number: '1',
    title: 'Recognize & Verify',
    summary: 'Act on official warnings or natural signs without delay.',
    icon: Icons.notifications_active,
    actions: [
      'Listen to emergency broadcasts, sirens, or mobile alerts.',
      'Watch for natural signs: ground shaking, receding ocean, or rising water.',
    ],
  ),
  _ResponseStep(
    number: '2',
    title: 'Protect Yourself Immediately',
    summary: 'Shield your head, neck, and airway first.',
    icon: Icons.shield,
    actions: [
      'Earthquake: Drop, Cover, and Hold On.',
      'Smoke or ash: Cover nose and mouth with an N95 mask or damp cloth.',
    ],
  ),
  _ResponseStep(
    number: '3',
    title: 'Evacuate or Shelter Safely',
    summary: 'Choose the right action for the hazard.',
    icon: Icons.directions_run,
    actions: [
      'Evacuate immediately for wildfires, tsunamis, or flash floods.',
      'Shelter in an interior, lowest-floor room for tornadoes or cyclones.',
    ],
  ),
  _ResponseStep(
    number: '4',
    title: 'Communicate & Conserve Power',
    summary: 'Keep lines open and save battery.',
    icon: Icons.cell_tower,
    actions: [
      'Send brief text messages instead of voice calls.',
      'Use a whistle or flashlight to signal rescuers if needed.',
    ],
  ),
  _ResponseStep(
    number: '5',
    title: 'Post-Disaster Recovery',
    summary: 'Wait for the official all-clear before returning.',
    icon: Icons.health_and_safety,
    actions: [
      'Check for gas leaks, downed power lines, and structural damage.',
      'Boil tap water until authorities confirm it is safe.',
    ],
  ),
];

class ResponseGuideScreen extends StatelessWidget {
  const ResponseGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Response Guide', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        itemCount: _responseSteps.length,
        itemBuilder: (context, index) {
          final step = _responseSteps[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: theme.colorScheme.primary,
                        child: Text(
                          step.number,
                          style: TextStyle(
                            color: theme.colorScheme.onPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Icon(step.icon, size: 20, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          step.title,
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    step.summary,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...step.actions.map(
                    (a) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_outline, size: 17, color: theme.colorScheme.primary),
                          const SizedBox(width: 8),
                          Expanded(child: Text(a, style: theme.textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
