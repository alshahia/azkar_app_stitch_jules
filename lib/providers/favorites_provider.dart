import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesProvider with ChangeNotifier {
  List<int> _favoriteIds = [];

  List<int> get favoriteIds => _favoriteIds;

  FavoritesProvider() {
    _loadFavorites();
  }

  void _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    _favoriteIds = (prefs.getStringList('favorites') ?? [])
        .map((id) => int.parse(id))
        .toList();
    notifyListeners();
  }

  void toggleFavorite(int azkarId) async {
    if (_favoriteIds.contains(azkarId)) {
      _favoriteIds.remove(azkarId);
    } else {
      _favoriteIds.add(azkarId);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        'favorites', _favoriteIds.map((id) => id.toString()).toList());
    notifyListeners();
  }
}
