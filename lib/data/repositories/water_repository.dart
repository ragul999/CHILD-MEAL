import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import '../models/water_record.dart';

class WaterRepository {
  WaterRepository({Database? database}) : _database = database;

  final Database? _database;
  static const _targetKey = 'child_meal_planner.hydration_target_ml';

  Future<Database> get database async {
    if (_database != null) {
      await ensureSchema(_database);
      return _database;
    }
    throw StateError('Water database is not available.');
  }

  Future<void> ensureSchema(Database database) async {
    await database.execute('''
      CREATE TABLE IF NOT EXISTS water_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        recorded_at TEXT NOT NULL,
        amount_ml INTEGER NOT NULL
      )
    ''');
  }

  Future<List<WaterRecord>> loadRecords(DateTime date) async {
    final db = await database;
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    final rows = await db.query(
      'water_records',
      where: 'recorded_at >= ? AND recorded_at < ?',
      whereArgs: [start.toIso8601String(), end.toIso8601String()],
      orderBy: 'recorded_at ASC',
    );
    return rows.map(WaterRecord.fromMap).toList();
  }

  Future<List<WaterRecord>> loadAllRecords() async {
    final db = await database;
    final rows = await db.query('water_records', orderBy: 'recorded_at ASC');
    return rows.map(WaterRecord.fromMap).toList();
  }

  Future<WaterRecord> addRecord({
    required DateTime date,
    required int amountMl,
  }) async {
    if (amountMl <= 0) {
      throw ArgumentError.value(amountMl, 'amountMl', 'Must be positive');
    }
    final db = await database;
    final id = await db.insert('water_records', {
      'recorded_at': date.toIso8601String(),
      'amount_ml': amountMl,
    });
    return WaterRecord(id: id, date: date, amountMl: amountMl);
  }

  Future<void> deleteRecord(int id) async {
    final db = await database;
    await db.delete('water_records', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearAll() async {
    final db = await database;
    await db.delete('water_records');
  }

  Future<int> loadTarget() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getInt(_targetKey) ?? 1200;
  }

  Future<void> saveTarget(int targetMl) async {
    if (targetMl <= 0) {
      throw ArgumentError.value(targetMl, 'targetMl', 'Must be positive');
    }
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setInt(_targetKey, targetMl);
    if (!saved) {
      throw StateError('Hydration target could not be saved.');
    }
  }

  int totalFor(List<WaterRecord> records) {
    return records.fold(0, (total, record) => total + record.amountMl);
  }
}
