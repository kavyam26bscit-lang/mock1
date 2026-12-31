import 'package:material_ui/material_ui.dart';

import '../data/disasters_data.dart';
import '../models/disaster.dart';

const Map<String, List<String>> _disasterEffects = {
  'earthquake': [
    'Structural collapse of buildings, bridges, and roads',
    'Secondary hazards: tsunamis, landslides, liquefaction, and gas-line fires',
    'Disruption of power, water, and communication networks',
  ],
  'tsunami': [
    'Massive coastal flooding and destruction of harbors and homes',
    'Contamination of freshwater wells and agricultural soil with saltwater',
    'Strong receding currents dragging debris and people out to sea',
  ],
  'hurricane': [
    'Severe wind damage to roofs, power lines, and trees',
    'Life-threatening coastal storm surge and inland river flooding',
    'Prolonged power outages and supply-chain disruptions',
  ],
  'wildfire': [
    'Destruction of forests, wildlife habitats, and entire neighborhoods',
    'Hazardous air quality from thick smoke and fine particulate matter',
    'Post-fire soil erosion increasing flash-flood and mudslide risk',
  ],
  'flood': [
    'Submersion of homes, vehicles, and critical infrastructure',
    'Waterborne disease risk from sewage and chemical runoff',
    'Crop loss and long-term mold damage in buildings',
  ],
  'volcano': [
    'Destruction from lava flows, pyroclastic surges, and lahars',
    'Widespread ashfall collapsing roofs and grounding air travel',
    'Respiratory irritation and temporary regional climate cooling',
  ],
  'tornado': [
    'Extreme localized destruction along a narrow damage path',
    'Airborne debris turning everyday objects into dangerous projectiles',
    'Downed power lines and ruptured gas lines',
  ],
  'drought': [
    'Severe water shortages for drinking, sanitation, and farming',
    'Crop failure, livestock loss, and rising food prices',
    'Dried-out vegetation creating extreme wildfire conditions',
  ],
  'landslide': [
    'Burial of roads, railways, and hillside communities',
    'Blocked rivers forming unstable natural dams that can burst',
    'Severed underground water, gas, and power lines',
  ],
  'pandemic': [
    'Widespread illness and overwhelmed hospitals and clinics',
    'Disruption to schools, workplaces, and global supply chains',
    'Long-term social, economic, and mental health impacts',
  ],
};

class CausesEffectsScreen extends StatelessWidget {
  const CausesEffectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Causes & Effects', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Card(
            color: theme.colorScheme.tertiaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.compare_arrows, color: theme.colorScheme.onTertiaryContainer),
                      const SizedBox(width: 8),
                      Text(
                        'Understanding Causes & Effects',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onTertiaryContainer,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Every disaster has underlying triggers (causes) and both immediate and cascading impacts (effects). Knowing the chain reaction helps communities prepare.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onTertiaryContainer,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          ...disastersData.map((disaster) {
            final catColor = disaster.category.color;
            final effects = _disasterEffects[disaster.id] ?? const <String>[];

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: catColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(disaster.icon, color: catColor, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            disaster.name,
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Causes',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: catColor,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    ...disaster.causes.map(
                      (c) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.bolt, size: 16, color: catColor),
                            const SizedBox(width: 6),
                            Expanded(child: Text(c, style: theme.textTheme.bodySmall)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Effects',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.error,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    ...effects.map(
                      (e) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.arrow_forward, size: 16, color: theme.colorScheme.error),
                            const SizedBox(width: 6),
                            Expanded(child: Text(e, style: theme.textTheme.bodySmall)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
