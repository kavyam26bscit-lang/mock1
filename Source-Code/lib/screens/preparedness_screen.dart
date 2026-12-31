import 'package:material_ui/material_ui.dart';

import '../services/storage_service.dart';

class _KitItem {
  final String id;
  final String title;
  final String detail;

  const _KitItem(this.id, this.title, this.detail);
}

const List<_KitItem> _emergencyKitItems = [
  _KitItem('water', 'Drinking Water', '4 liters (1 gallon) per person per day for at least 3 days'),
  _KitItem('food', 'Non-Perishable Food', '3-day supply of canned or dry food + manual can opener'),
  _KitItem('first_aid', 'First Aid Kit', 'Bandages, antiseptic, pain relievers, prescription meds'),
  _KitItem('flashlight', 'Flashlight & Batteries', 'LED flashlight or headlamp + spare batteries'),
  _KitItem('radio', 'Battery / Hand-Crank Radio', 'NOAA / emergency broadcast receiver'),
  _KitItem('power_bank', 'Charged Power Bank', 'Portable charger and cables for mobile devices'),
  _KitItem('masks', 'N95 / Dust Masks', 'Protection against smoke, ash, and airborne particulates'),
  _KitItem('documents', 'Important Documents', 'IDs, insurance, medical records in a waterproof pouch'),
  _KitItem('cash', 'Emergency Cash', 'Small bills in case ATMs and card networks are down'),
  _KitItem('whistle', 'Signal Whistle', 'To signal for help if trapped under debris'),
];

class PreparednessScreen extends StatefulWidget {
  final StorageService storage;

  const PreparednessScreen({super.key, required this.storage});

  @override
  State<PreparednessScreen> createState() => _PreparednessScreenState();
}

class _PreparednessScreenState extends State<PreparednessScreen> {
  Set<String> _checkedIds = <String>{};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final loaded = await widget.storage.loadCheckedKitItems();
    if (!mounted) return;
    setState(() => _checkedIds = loaded);
  }

  Future<void> _toggle(String id) async {
    setState(() {
      if (_checkedIds.contains(id)) {
        _checkedIds.remove(id);
      } else {
        _checkedIds.add(id);
      }
    });
    await widget.storage.saveCheckedKitItems(_checkedIds);
  }

  Future<void> _resetChecklist() async {
    setState(() => _checkedIds.clear());
    await widget.storage.saveCheckedKitItems(_checkedIds);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = _emergencyKitItems.length;
    final done = _checkedIds.length;
    final progress = total == 0 ? 0.0 : done / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Preparation Checklist', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          if (_checkedIds.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Reset checklist',
              onPressed: _resetChecklist,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Card(
            color: theme.colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.shield, color: theme.colorScheme.onSecondaryContainer),
                      const SizedBox(width: 8),
                      Text(
                        'Before a Disaster Strikes',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onSecondaryContainer,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Preparing ahead of time reduces panic and keeps your household self-sufficient for at least 72 hours.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '1. Family & Communication Plan',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const _PrepTipCard(
            icon: Icons.groups,
            title: 'Set Two Meeting Points',
            description: 'Choose one spot right outside your home and another outside your neighborhood in case you cannot return.',
          ),
          const _PrepTipCard(
            icon: Icons.contact_phone,
            title: 'Out-of-Area Contact',
            description: 'Pick one friend or relative in another city as a central check-in contact; local phone lines often jam first.',
          ),
          const _PrepTipCard(
            icon: Icons.event_repeat,
            title: 'Practice & Refresh Twice a Year',
            description: 'Run a quick family evacuation drill and replace expired food, water, and batteries every 6–12 months.',
          ),
          const SizedBox(height: 16),
          Text(
            '2. Home & Utility Readiness',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const _PrepTipCard(
            icon: Icons.power_off,
            title: 'Know Your Shut-Off Valves',
            description: 'Learn where and how to turn off your home\'s main gas, water, and electrical breakers safely.',
          ),
          const _PrepTipCard(
            icon: Icons.folder_special,
            title: 'Back Up Important Records',
            description: 'Store copies of IDs, insurance policies, and medical records in a waterproof pouch and encrypted cloud storage.',
          ),
          const SizedBox(height: 16),
          Text(
            '3. 72-Hour Emergency Kit',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Kit Readiness', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                      Text(
                        '$done / $total ready',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(value: progress, minHeight: 10),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ..._emergencyKitItems.map((item) {
            final checked = _checkedIds.contains(item.id);
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: CheckboxListTile(
                value: checked,
                onChanged: (_) => _toggle(item.id),
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    decoration: checked ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(item.detail),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _PrepTipCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _PrepTipCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.12),
          child: Icon(icon, color: theme.colorScheme.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(description),
      ),
    );
  }
}
