import 'package:sqflite/sqflite.dart';

import '../models/food_diary_entry.dart';

class FoodDiaryRepository {
  FoodDiaryRepository({Database? database}) : _database = database;

  final Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      await ensureSchema(_database);
      return _database;
    }
    throw StateError('Food diary database is not available.');
  }

  Future<void> ensureSchema(Database database) async {
    await database.execute('''
      CREATE TABLE IF NOT EXISTS food_diary_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        quantity TEXT NOT NULL,
        meal_type TEXT NOT NULL,
        consumed_at TEXT NOT NULL,
        notes TEXT NOT NULL
      )
    ''');
  }

  Future<List<FoodDiaryEntry>> loadEntries() async {
    final db = await database;
    final rows = await db.query(
      'food_diary_entries',
      orderBy: 'consumed_at DESC',
    );
    return rows.map(FoodDiaryEntry.fromMap).toList();
  }

  Future<FoodDiaryEntry> addEntry(FoodDiaryEntry entry) async {
    final db = await database;
    final id = await db.insert(
      'food_diary_entries',
      entry.toMap()..remove('id'),
    );
    return entry.copyWith(id: id);
  }

  Future<void> updateEntry(FoodDiaryEntry entry) async {
    final db = await database;
    await db.update(
      'food_diary_entries',
      entry.toMap(),
      where: 'id = ?',
      whereArgs: [entry.id],
    );
  }

  Future<void> deleteEntry(int id) async {
    final db = await database;
    await db.delete('food_diary_entries', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearAll() async {
    final db = await database;
    await db.delete('food_diary_entries');
  }
}
