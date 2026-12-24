import 'package:shared_preferences/shared_preferences.dart';

class ShoppingListRepository {
  const ShoppingListRepository();

  static const _checkedKey = 'child_meal_planner.shopping_checked';

  Future<Set<String>> loadChecked() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getStringList(_checkedKey)?.toSet() ?? {};
  }

  Future<void> toggle(String itemId) async {
    final preferences = await SharedPreferences.getInstance();
    final checked = preferences.getStringList(_checkedKey)?.toSet() ?? {};
    if (checked.contains(itemId)) {
      checked.remove(itemId);
    } else {
      checked.add(itemId);
    }
    final saved = await preferences.setStringList(
      _checkedKey,
      checked.toList(),
    );
    if (!saved) {
      throw StateError('Shopping item could not be saved.');
    }
  }
}
