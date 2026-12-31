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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = _emergencyKitItems.length;
    final done = _checkedIds.length;
    final progress = total == 0 ? 0.0 : done / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('72-Hour Emergency Kit', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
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
