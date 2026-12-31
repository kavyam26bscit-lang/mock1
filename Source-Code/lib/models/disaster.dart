import 'package:material_ui/material_ui.dart';

enum DisasterCategory {
  geological,
  meteorological,
  hydrological,
  climatological,
  biological,
}

extension DisasterCategoryX on DisasterCategory {
  String get label {
    switch (this) {
      case DisasterCategory.geological:
        return 'Geological';
      case DisasterCategory.meteorological:
        return 'Meteorological';
      case DisasterCategory.hydrological:
        return 'Hydrological';
      case DisasterCategory.climatological:
        return 'Climatological';
      case DisasterCategory.biological:
        return 'Biological';
    }
  }

  Color get color {
    switch (this) {
      case DisasterCategory.geological:
        return const Color(0xFFD95D39);
      case DisasterCategory.meteorological:
        return const Color(0xFF2B6CB0);
      case DisasterCategory.hydrological:
        return const Color(0xFF0D9488);
      case DisasterCategory.climatological:
        return const Color(0xFFD97706);
      case DisasterCategory.biological:
        return const Color(0xFF7C3AED);
    }
  }

  IconData get icon {
    switch (this) {
      case DisasterCategory.geological:
        return Icons.terrain;
      case DisasterCategory.meteorological:
        return Icons.cyclone;
      case DisasterCategory.hydrological:
        return Icons.water;
      case DisasterCategory.climatological:
        return Icons.wb_sunny;
      case DisasterCategory.biological:
        return Icons.biotech;
    }
  }
}

class HistoricalEvent {
  final String title;
  final String year;
  final String location;
  final String impact;

  const HistoricalEvent({
    required this.title,
    required this.year,
    required this.location,
    required this.impact,
  });
}

class Disaster {
  final String id;
  final String name;
  final String subtitle;
  final DisasterCategory category;
  final IconData icon;
  final String severityScale;
  final String summary;
  final List<String> causes;
  final List<String> warningSigns;
  final List<String> beforeSteps;
  final List<String> duringSteps;
  final List<String> afterSteps;
  final List<String> keyFacts;
  final List<HistoricalEvent> historicalEvents;

  const Disaster({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.severityScale,
    required this.summary,
    required this.causes,
    required this.warningSigns,
    required this.beforeSteps,
    required this.duringSteps,
    required this.afterSteps,
    required this.keyFacts,
    required this.historicalEvents,
  });
}
