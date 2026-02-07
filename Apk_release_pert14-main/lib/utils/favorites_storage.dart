import 'package:shared_preferences/shared_preferences.dart';

class FavoritesStorage {
  static const String _favoritesKey = 'favorite_events';
  static late SharedPreferences _prefs;

  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> addFavorite(String eventId) async {
    final favorites = getFavorites();
    favorites.add(eventId);
    await _prefs.setStringList(_favoritesKey, favorites);
  }

  static Future<void> removeFavorite(String eventId) async {
    final favorites = getFavorites();
    favorites.remove(eventId);
    await _prefs.setStringList(_favoritesKey, favorites);
  }

  static List<String> getFavorites() {
    return _prefs.getStringList(_favoritesKey) ?? [];
  }

  static bool isFavorite(String eventId) {
    return getFavorites().contains(eventId);
  }

  static Future<void> clearFavorites() async {
    await _prefs.remove(_favoritesKey);
  }
}
