import 'package:flutter/foundation.dart';

import '../../data/models/meal.dart';
import '../../data/repositories/meal_plan_repository.dart';

class MealPlanController extends ChangeNotifier {
  MealPlanController(this._repository);

  final MealPlanRepository _repository;
  MealPlanRepository get repository => _repository;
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
    try {
      await _repository.addMeal(meal);
      _meals = [..._meals, meal];
      _error = null;
    } on Object catch (error) {
      _error = 'Unable to add this meal: $error';
    }
    notifyListeners();
  }

  Future<void> toggleMeal(Meal meal) async {
    final updatedMeal = meal.copyWith(isDone: !meal.isDone);
    try {
      await _repository.updateMeal(updatedMeal);
      _meals = _meals
          .map((item) => item.id == meal.id ? updatedMeal : item)
          .toList();
      _error = null;
    } on Object catch (error) {
      _error = 'Unable to update this meal: $error';
    }
    notifyListeners();
  }

  Future<void> deleteMeal(Meal meal) async {
    try {
      await _repository.deleteMeal(meal.id);
      _meals = _meals.where((item) => item.id != meal.id).toList();
      _error = null;
    } on Object catch (error) {
      _error = 'Unable to delete this meal: $error';
    }
    notifyListeners();
  }

  Future<void> updateMeal(Meal meal) async {
    try {
      await _repository.updateMeal(meal);
      _meals = _meals.map((item) => item.id == meal.id ? meal : item).toList();
      _error = null;
    } on Object catch (error) {
      _error = 'Unable to edit this meal: $error';
    }
    notifyListeners();
  }

  Future<void> copyMeal(Meal meal, DateTime targetDate) async {
    try {
      await _repository.copyMeal(meal: meal, targetDate: targetDate);
      await load();
      _error = null;
    } on Object catch (error) {
      _error = 'Unable to copy this meal: $error';
    }
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
