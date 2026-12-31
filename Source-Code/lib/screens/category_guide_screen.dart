import 'package:material_ui/material_ui.dart';

import '../models/disaster.dart';
import '../widgets/disaster_card.dart';
import 'disaster_detail_screen.dart';

class _CategoryTopic {
  final String mechanism;
  final String monitoring;
  final List<String> primaryHazards;
  final String preparednessFocus;
  final String realWorldExample;

  const _CategoryTopic({
    required this.mechanism,
    required this.monitoring,
    required this.primaryHazards,
    required this.preparednessFocus,
    required this.realWorldExample,
  });
}

const Map<DisasterCategory, _CategoryTopic> _categoryTopics = {
  DisasterCategory.geological: _CategoryTopic(
    mechanism:
        'Geological disasters originate from internal Earth processes—tectonic plate collisions, fault ruptures, magma movement, or gravity-driven slope failure.',
    monitoring: 'Seismographs, GPS ground-deformation sensors, tiltmeters, and volcanic gas spectrometers.',
    primaryHazards: [
      'Intense ground shaking and structural collapse',
      'Pyroclastic flows, lava, and abrasive volcanic ash',
      'Rapid landslides, rockfalls, and soil liquefaction',
    ],
    preparednessFocus: 'Secure heavy furniture, know structural safe spots, and keep N95 masks and sturdy shoes nearby.',
    realWorldExample: '2011 Tohoku Earthquake (Japan, Mw 9.1): A massive undersea fault rupture triggered violent shaking and a devastating tsunami.',
  ),
  DisasterCategory.meteorological: _CategoryTopic(
    mechanism:
        'Meteorological disasters are driven by short-term atmospheric instability—rapid pressure drops, warm ocean evaporation, and strong vertical wind shear.',
    monitoring: 'Doppler weather radar, geostationary satellites, barometers, and storm-chaser spotter networks.',
    primaryHazards: [
      'Extreme sustained winds and flying debris',
      'Violent rotating updrafts (tornadoes)',
      'Coastal storm surge and intense squall-line rainfall',
    ],
    preparednessFocus: 'Identify an interior windowless safe room, board windows when warned, and keep a weather radio.',
    realWorldExample: '2005 Hurricane Katrina (USA): A Category 5/3 tropical cyclone whose storm surge overwhelmed levees in New Orleans.',
  ),
  DisasterCategory.hydrological: _CategoryTopic(
    mechanism:
        'Hydrological disasters occur when water systems overflow, surge, or are suddenly displaced—often triggered by heavy rain, snowmelt, or undersea quakes.',
    monitoring: 'River and stream gauges, deep-ocean tsunami buoys (DART), and flash-flood radar estimates.',
    primaryHazards: [
      'Fast-moving floodwaters capable of sweeping away vehicles',
      'Sudden coastal inundation from tsunami wave trains',
      'Water contamination, sewage overflow, and mold',
    ],
    preparednessFocus: 'Know local flood/tsunami evacuation zones, never drive through water, and store clean drinking water.',
    realWorldExample: '2022 Pakistan Monsoon Floods: Extreme seasonal rainfall submerged one-third of the country, affecting 33 million people.',
  ),
  DisasterCategory.climatological: _CategoryTopic(
    mechanism:
        'Climatological disasters develop over weeks, months, or seasons due to persistent high-pressure ridges, prolonged heat, and rainfall deficits.',
    monitoring: 'Drought severity indices, satellite vegetation-moisture maps, and Fire Weather / Red Flag alerts.',
    primaryHazards: [
      'Fast-spreading wildfires driven by dry fuel and wind',
      'Crop failure, water scarcity, and heat-related illness',
      'Post-fire mudslides when rain falls on burned slopes',
    ],
    preparednessFocus: 'Create defensible space around homes, conserve water, and keep N95 masks for wildfire smoke.',
    realWorldExample: '2019–2020 Australian Black Summer: Prolonged drought and heatwaves fueled bushfires across 24 million hectares.',
  ),
  DisasterCategory.biological: _CategoryTopic(
    mechanism:
        'Biological disasters involve infectious pathogens—viruses, bacteria, or toxins—spreading rapidly through human, animal, or vector-borne transmission.',
    monitoring: 'Public health surveillance, wastewater testing, genomic sequencing, and WHO/CDC advisories.',
    primaryHazards: [
      'Exponential person-to-person disease transmission',
      'Overwhelmed hospitals and disrupted supply chains',
      'Misinformation delaying effective public health measures',
    ],
    preparednessFocus: 'Maintain a 2-week supply of medications and hygiene items, stay up to date on vaccines, and follow verified health guidance.',
    realWorldExample: '2019–2023 COVID-19 Pandemic: A novel coronavirus (SARS-CoV-2) spread globally through respiratory transmission.',
  ),
};

class CategoryGuideScreen extends StatelessWidget {
  final DisasterCategory category;
  final List<Disaster> disasters;
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;

  const CategoryGuideScreen({
    super.key,
    required this.category,
    required this.disasters,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final topic = _categoryTopics[category]!;
    final catColor = category.color;
    final matching = disasters.where((d) => d.category == category).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('${category.label} Disasters'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: catColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: catColor.withValues(alpha: 0.2),
                  child: Icon(category.icon, color: catColor, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${category.label} Category',
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        '${matching.length} ${matching.length == 1 ? 'entry' : 'entries'} in encyclopedia',
                        style: theme.textTheme.labelMedium?.copyWith(color: catColor, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('How It Works', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(topic.mechanism, style: theme.textTheme.bodyMedium?.copyWith(height: 1.45)),
          const SizedBox(height: 16),
          Text('Monitoring & Early Warning', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(topic.monitoring, style: theme.textTheme.bodyMedium?.copyWith(height: 1.45)),
          const SizedBox(height: 16),
          Text('Primary Hazards', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          ...topic.primaryHazards.map(
            (h) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.arrow_right, color: catColor, size: 20),
                  const SizedBox(width: 6),
                  Expanded(child: Text(h, style: theme.textTheme.bodyMedium)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: catColor.withValues(alpha: 0.1),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Preparedness Focus',
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800, color: catColor),
                  ),
                  const SizedBox(height: 4),
                  Text(topic.preparednessFocus, style: theme.textTheme.bodySmall?.copyWith(height: 1.4)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.history_edu, size: 18, color: catColor),
                      const SizedBox(width: 6),
                      Text(
                        'Real-World Example',
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800, color: catColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(topic.realWorldExample, style: theme.textTheme.bodySmall?.copyWith(height: 1.4)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Disasters in This Category',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ...matching.map(
            (disaster) => DisasterCard(
              disaster: disaster,
              isBookmarked: bookmarkedIds.contains(disaster.id),
              onToggleBookmark: () => onToggleBookmark(disaster.id),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => DisasterDetailScreen(
                      disaster: disaster,
                      isBookmarked: bookmarkedIds.contains(disaster.id),
                      onToggleBookmark: () => onToggleBookmark(disaster.id),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
