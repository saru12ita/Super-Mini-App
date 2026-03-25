import 'package:flutter/material.dart';
import 'package:super_app/Screens/Mini_App.dart';

class MiniAppsProvider extends ChangeNotifier {
  // Internal list — cloned from sample data so mutations don't affect originals
  final List<MiniApp> _apps = allMiniApps.map((a) => a.copyWith()).toList();

  String _searchQuery = '';
  MiniAppCategory _selectedCategory = MiniAppCategory.all;

  // ─── Getters ────────────────────────────────────────────────────────────────

  String get searchQuery => _searchQuery;
  MiniAppCategory get selectedCategory => _selectedCategory;

  List<MiniApp> get pinnedApps => _apps.where((a) => a.isPinned).toList();

  List<MiniApp> get recentApps {
    final withRecent = _apps.where((a) => a.lastUsed != null).toList();
    withRecent.sort((a, b) => b.lastUsed!.compareTo(a.lastUsed!));
    return withRecent.take(5).toList();
  }

  List<MiniApp> get allApps => List.unmodifiable(_apps);

  List<MiniApp> get filteredApps {
    var result = _apps.toList();

    // filter by category
    if (_selectedCategory != MiniAppCategory.all) {
      result = result.where((a) => a.category == _selectedCategory).toList();
    }

    // filter by search
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result
          .where(
            (a) =>
                a.name.toLowerCase().contains(q) ||
                a.description.toLowerCase().contains(q) ||
                a.category.label.toLowerCase().contains(q),
          )
          .toList();
    }

    return result;
  }

  Map<MiniAppCategory, List<MiniApp>> get appsByCategory {
    final Map<MiniAppCategory, List<MiniApp>> map = {};
    for (final app in _apps) {
      map.putIfAbsent(app.category, () => []).add(app);
    }
    return map;
  }

  List<MiniApp> get newApps => _apps.where((a) => a.isNew).toList();

  bool get isSearching => _searchQuery.isNotEmpty;

  // ─── Actions ────────────────────────────────────────────────────────────────

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }

  void setCategory(MiniAppCategory category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void togglePin(String appId) {
    final index = _apps.indexWhere((a) => a.id == appId);
    if (index == -1) return;
    _apps[index] = _apps[index].copyWith(isPinned: !_apps[index].isPinned);
    notifyListeners();
  }

  void recordUsage(String appId) {
    final index = _apps.indexWhere((a) => a.id == appId);
    if (index == -1) return;
    _apps[index] = _apps[index].copyWith(lastUsed: DateTime.now());
    notifyListeners();
  }

  void reorderPinned(int oldIndex, int newIndex) {
    final pinned = pinnedApps;
    if (oldIndex < newIndex) newIndex--;
    final item = pinned.removeAt(oldIndex);
    pinned.insert(newIndex, item);

    // Sync back to main list keeping order
    final pinnedIds = pinned.map((a) => a.id).toList();
    _apps.sort((a, b) {
      if (!a.isPinned && !b.isPinned) return 0;
      if (a.isPinned && !b.isPinned) return -1;
      if (!a.isPinned && b.isPinned) return 1;
      return pinnedIds.indexOf(a.id).compareTo(pinnedIds.indexOf(b.id));
    });
    notifyListeners();
  }
}
