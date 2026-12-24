import 'package:shared_preferences/shared_preferences.dart';

class FavoritesRepository {
  static const _key = 'child_meal_planner.favorite_recipes';

  Future<Set<String>> loadFavorites() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getStringList(_key)?.toSet() ?? {};
  }

  Future<void> toggle(String recipeId) async {
    final preferences = await SharedPreferences.getInstance();
    final favorites = preferences.getStringList(_key)?.toSet() ?? {};
    if (favorites.contains(recipeId)) {
      favorites.remove(recipeId);
    } else {
      favorites.add(recipeId);
    }
    final saved = await preferences.setStringList(_key, favorites.toList());
    if (!saved) {
      throw StateError('Favorite could not be saved.');
    }
  }

  Future<bool> isFavorite(String recipeId) async {
    final favorites = await loadFavorites();
    return favorites.contains(recipeId);
  }
}
