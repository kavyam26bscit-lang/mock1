import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const _bookmarksKey = 'disastera_bookmarks';
  static const _kitCheckedKey = 'disastera_kit_checked';

  Future<Set<String>> loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_bookmarksKey) ?? const <String>[]).toSet();
  }

  Future<void> saveBookmarks(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, ids.toList());
  }

  Future<Set<String>> loadCheckedKitItems() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_kitCheckedKey) ?? const <String>[]).toSet();
  }

  Future<void> saveCheckedKitItems(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kitCheckedKey, ids.toList());
  }
}
