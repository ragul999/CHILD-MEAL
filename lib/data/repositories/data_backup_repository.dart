import 'dart:convert';

import '../models/child_profile.dart';
import '../models/food_diary_entry.dart';
import '../models/meal.dart';
import '../models/water_record.dart';
import 'child_profile_repository.dart';
import 'food_diary_repository.dart';
import 'meal_plan_repository.dart';
import 'water_repository.dart';

class DataBackupRepository {
  const DataBackupRepository({
    required this.profileRepository,
    required this.mealRepository,
    required this.diaryRepository,
    required this.waterRepository,
  });

  final ChildProfileRepository profileRepository;
  final MealPlanRepository mealRepository;
  final FoodDiaryRepository diaryRepository;
  final WaterRepository waterRepository;

  Future<String> exportJson() async {
    final profiles = await profileRepository.loadProfiles();
    final meals = await mealRepository.loadMeals();
    final entries = await diaryRepository.loadEntries();
    final water = await waterRepository.loadAllRecords();
    final data = {
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'profiles': profiles.map((profile) => profile.toMap()).toList(),
      'meals': meals.map((meal) => meal.toJson()).toList(),
      'diary': entries.map((entry) => entry.toMap()).toList(),
      'water': water.map((record) => record.toMap()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(data);
  }

  Future<void> restoreJson(String json) async {
    final data = jsonDecode(json) as Map<String, Object?>;
    final profiles = (data['profiles'] as List<Object?>)
        .map((item) => ChildProfile.fromMap(item as Map<String, Object?>))
        .toList();
    final meals = (data['meals'] as List<Object?>)
        .map((item) => Meal.fromJson(item as Map<String, Object?>))
        .toList();
    final diary = (data['diary'] as List<Object?>)
        .map((item) => FoodDiaryEntry.fromMap(item as Map<String, Object?>))
        .toList();
    final water = (data['water'] as List<Object?>)
        .map((item) => WaterRecord.fromMap(item as Map<String, Object?>))
        .toList();

    await profileRepository.clearAll();
    await mealRepository.clearAll();
    await diaryRepository.clearAll();
    await waterRepository.clearAll();

    for (final profile in profiles) {
      await profileRepository.addProfile(
        name: profile.name,
        dateOfBirth: profile.dateOfBirth,
        dietaryPreferences: profile.dietaryPreferences,
        allergies: profile.allergies,
        imagePath: profile.imagePath,
      );
    }
    for (final meal in meals) {
      await mealRepository.addMeal(meal);
    }
    for (final entry in diary) {
      await diaryRepository.addEntry(entry);
    }
    for (final record in water) {
      await waterRepository.addRecord(
        date: record.date,
        amountMl: record.amountMl,
      );
    }
  }
}
