import 'package:flutter/foundation.dart';

import '../../data/models/meal.dart';
import '../../data/repositories/meal_plan_repository.dart';

class MealPlanController extends ChangeNotifier {
  MealPlanController(this._repository);

  final MealPlanRepository _repository;
  List<Meal> _meals = [];
  bool _isLoading = true;
  String? _error;

  List<Meal> get meals => List.unmodifiable(_meals);
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<Meal> mealsForDate(DateTime date) {
    return _meals.where((meal) => Meal.isSameDate(meal.date, date)).toList()
      ..sort((a, b) => a.type.index.compareTo(b.type.index));
  }

  Future<void> load() async {
    try {
      _meals = await _repository.loadMeals();
      _error = null;
    } on Object catch (error) {
      _error = 'Unable to load the meal plan: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addMeal(Meal meal) async {
    final updated = [..._meals, meal];
    try {
      await _repository.saveMeals(updated);
      _meals = updated;
      _error = null;
    } on Object catch (error) {
      _error = 'Unable to add this meal: $error';
    }
    notifyListeners();
  }

  Future<void> toggleMeal(Meal meal) async {
    final updated = _meals
        .map(
          (item) =>
              item.id == meal.id ? item.copyWith(isDone: !item.isDone) : item,
        )
        .toList();
    try {
      await _repository.saveMeals(updated);
      _meals = updated;
      _error = null;
    } on Object catch (error) {
      _error = 'Unable to update this meal: $error';
    }
    notifyListeners();
  }

  Future<void> deleteMeal(Meal meal) async {
    final updated = _meals.where((item) => item.id != meal.id).toList();
    try {
      await _repository.saveMeals(updated);
      _meals = updated;
      _error = null;
    } on Object catch (error) {
      _error = 'Unable to delete this meal: $error';
    }
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
