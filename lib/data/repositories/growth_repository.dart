import 'package:sqflite/sqflite.dart';

import '../models/growth_record.dart';

class GrowthRepository {
  GrowthRepository({Database? database}) : _database = database;

  final Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      await ensureSchema(_database);
      return _database;
    }
    throw StateError('Growth database is not available.');
  }

  Future<void> ensureSchema(Database database) async {
    await database.execute('''
      CREATE TABLE IF NOT EXISTS growth_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        child_id INTEGER NOT NULL,
        recorded_at TEXT NOT NULL,
        height_cm REAL NOT NULL,
        weight_kg REAL NOT NULL,
        FOREIGN KEY (child_id) REFERENCES child_profiles(id)
          ON DELETE CASCADE
      )
    ''');
  }

  Future<List<GrowthRecord>> loadRecords(int childId) async {
    final db = await database;
    final rows = await db.query(
      'growth_records',
      where: 'child_id = ?',
      whereArgs: [childId],
      orderBy: 'recorded_at ASC',
    );
    return rows.map(GrowthRecord.fromMap).toList();
  }

  Future<GrowthRecord> addRecord({
    required int childId,
    required DateTime date,
    required double heightCm,
    required double weightKg,
  }) async {
    final db = await database;
    final id = await db.insert('growth_records', {
      'child_id': childId,
      'recorded_at': date.toIso8601String(),
      'height_cm': heightCm,
      'weight_kg': weightKg,
    });
    return GrowthRecord(
      id: id,
      childId: childId,
      date: date,
      heightCm: heightCm,
      weightKg: weightKg,
    );
  }

  Future<void> deleteRecord(int id) async {
    final db = await database;
    await db.delete('growth_records', where: 'id = ?', whereArgs: [id]);
  }
}
