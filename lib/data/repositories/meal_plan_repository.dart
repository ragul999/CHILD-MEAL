import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/meal.dart';

class MealPlanRepository {
  MealPlanRepository({Database? database}) : _database = database;

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      await ensureSchema(_database!);
      return _database!;
    }
    final databasePath = await getDatabasesPath();
    _database = await openDatabase(
      join(databasePath, 'child_meal_planner.db'),
      version: 1,
      onCreate: (database, _) async {
        await _createTable(database);
      },
    );
    return _database!;
  }

  Future<void> ensureSchema(Database database) async {
    await _createTable(database);
  }

  Future<void> _createTable(Database database) async {
    await database.execute('''
      CREATE TABLE IF NOT EXISTS planned_meals (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        notes TEXT NOT NULL,
        meal_type TEXT NOT NULL,
        planned_date TEXT NOT NULL,
        prep_minutes INTEGER NOT NULL,
        ingredients TEXT NOT NULL,
        is_done INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  Future<List<Meal>> loadMeals() async {
    final db = await database;
    final rows = await db.query('planned_meals', orderBy: 'planned_date ASC');
    return rows.map(_fromMap).toList();
  }

  Future<Meal> addMeal(Meal meal) async {
    final db = await database;
    await db.insert(
      'planned_meals',
      _toMap(meal),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return meal;
  }

  Future<void> updateMeal(Meal meal) async {
    final db = await database;
    await db.update(
      'planned_meals',
      _toMap(meal),
      where: 'id = ?',
      whereArgs: [meal.id],
    );
  }

  Future<void> deleteMeal(String id) async {
    final db = await database;
    await db.delete('planned_meals', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearAll() async {
    final db = await database;
    await db.delete('planned_meals');
  }

  Future<void> copyMeal({
    required Meal meal,
    required DateTime targetDate,
  }) async {
    final copied = Meal(
      id: '${meal.id}-${targetDate.microsecondsSinceEpoch}',
      title: meal.title,
      notes: meal.notes,
      type: meal.type,
      date: Meal.normalizeDate(targetDate),
      prepMinutes: meal.prepMinutes,
      ingredients: meal.ingredients,
      isDone: false,
    );
    await addMeal(copied);
  }

  Map<String, Object?> _toMap(Meal meal) {
    return {
      'id': meal.id,
      'title': meal.title,
      'notes': meal.notes,
      'meal_type': meal.type.name,
      'planned_date': Meal.normalizeDate(meal.date).toIso8601String(),
      'prep_minutes': meal.prepMinutes,
      'ingredients': meal.ingredients.join('|'),
      'is_done': meal.isDone ? 1 : 0,
    };
  }

  Meal _fromMap(Map<String, Object?> map) {
    final ingredients = map['ingredients'] as String;
    return Meal(
      id: map['id'] as String,
      title: map['title'] as String,
      notes: map['notes'] as String,
      type: MealType.values.byName(map['meal_type'] as String),
      date: DateTime.parse(map['planned_date'] as String),
      prepMinutes: map['prep_minutes'] as int,
      ingredients: ingredients.isEmpty ? const [] : ingredients.split('|'),
      isDone: (map['is_done'] as int) == 1,
    );
  }
}
