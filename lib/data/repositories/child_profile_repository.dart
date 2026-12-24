import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/child_profile.dart';
import 'growth_repository.dart';

class ChildProfileRepository {
  ChildProfileRepository({Database? database}) : _database = database;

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
        await database.execute('''
          CREATE TABLE child_profiles (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            date_of_birth TEXT NOT NULL,
            dietary_preferences TEXT NOT NULL,
            allergies TEXT NOT NULL,
            image_path TEXT
          )
        ''');
      },
    );
    return _database!;
  }

  Future<void> ensureSchema(Database database) async {
    await database.execute('''
      CREATE TABLE IF NOT EXISTS child_profiles (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        date_of_birth TEXT NOT NULL,
        dietary_preferences TEXT NOT NULL,
        allergies TEXT NOT NULL,
        image_path TEXT
      )
    ''');
    await GrowthRepository(database: database).ensureSchema(database);
  }

  Future<List<ChildProfile>> loadProfiles() async {
    final db = await database;
    final rows = await db.query('child_profiles', orderBy: 'id ASC');
    return rows.map(ChildProfile.fromMap).toList();
  }

  Future<ChildProfile> addProfile({
    required String name,
    required DateTime dateOfBirth,
    required List<String> dietaryPreferences,
    required List<String> allergies,
    String? imagePath,
  }) async {
    final db = await database;
    final id = await db.insert('child_profiles', {
      'name': name.trim(),
      'date_of_birth': dateOfBirth.toIso8601String(),
      'dietary_preferences': dietaryPreferences.join('|'),
      'allergies': allergies.join('|'),
      'image_path': imagePath,
    });
    return ChildProfile(
      id: id,
      name: name.trim(),
      dateOfBirth: dateOfBirth,
      dietaryPreferences: dietaryPreferences,
      allergies: allergies,
      imagePath: imagePath,
    );
  }

  Future<void> updateProfile(ChildProfile profile) async {
    final db = await database;
    await db.update(
      'child_profiles',
      profile.toMap(),
      where: 'id = ?',
      whereArgs: [profile.id],
    );
  }

  Future<void> deleteProfile(int id) async {
    final db = await database;
    await db.delete('child_profiles', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearAll() async {
    final db = await database;
    await db.delete('child_profiles');
  }
}
