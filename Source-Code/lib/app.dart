import 'package:material_ui/material_ui.dart';

import 'data/disasters_data.dart';
import 'models/disaster.dart';
import 'screens/awareness_screen.dart';
import 'screens/encyclopedia_screen.dart';
import 'screens/home_screen.dart';
import 'screens/preparedness_screen.dart';
import 'screens/saved_screen.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

class DisasteraApp extends StatefulWidget {
  const DisasteraApp({super.key});

  @override
  State<DisasteraApp> createState() => _DisasteraAppState();
}

class _DisasteraAppState extends State<DisasteraApp> {
  final StorageService _storage = StorageService();
  int _selectedIndex = 0;
  Set<String> _bookmarkedIds = <String>{};

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  Future<void> _loadBookmarks() async {
    final loaded = await _storage.loadBookmarks();
    if (!mounted) return;
    setState(() => _bookmarkedIds = loaded);
  }

  Future<void> _toggleBookmark(String id) async {
    setState(() {
      if (_bookmarkedIds.contains(id)) {
        _bookmarkedIds.remove(id);
      } else {
        _bookmarkedIds.add(id);
      }
    });
    await _storage.saveBookmarks(_bookmarkedIds);
  }

  @override
  Widget build(BuildContext context) {
    final List<Disaster> bookmarkedDisasters =
        disastersData.where((d) => _bookmarkedIds.contains(d.id)).toList();

    final destinations = <Widget>[
      HomeScreen(
        disasters: disastersData,
        bookmarkedIds: _bookmarkedIds,
        onToggleBookmark: _toggleBookmark,
        onOpenEncyclopedia: () => setState(() => _selectedIndex = 1),
        onOpenPreparedness: () => setState(() => _selectedIndex = 4),
      ),
      EncyclopediaScreen(
        disasters: disastersData,
        bookmarkedIds: _bookmarkedIds,
        onToggleBookmark: _toggleBookmark,
      ),
      const AwarenessScreen(),
      SavedScreen(
        savedDisasters: bookmarkedDisasters,
        bookmarkedIds: _bookmarkedIds,
        onToggleBookmark: _toggleBookmark,
        onBrowseAll: () => setState(() => _selectedIndex = 1),
      ),
      PreparednessScreen(storage: _storage),
    ];

    return MaterialApp(
      title: 'Disastera',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: 'Encyclopedia',
            ),
            NavigationDestination(
              icon: Icon(Icons.school_outlined),
              selectedIcon: Icon(Icons.school),
              label: 'Awareness',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmark_border),
              selectedIcon: Icon(Icons.bookmark),
              label: 'Saved',
            ),
            NavigationDestination(
              icon: Icon(Icons.health_and_safety_outlined),
              selectedIcon: Icon(Icons.health_and_safety),
              label: 'Preparedness',
            ),
          ],
        ),
      ),
    );
  }
}
