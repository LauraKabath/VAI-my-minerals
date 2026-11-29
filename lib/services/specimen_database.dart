import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart' as path;

import '../models/mineral_specimen.dart';

class SpecimenDatabase {
  static const String _tableName = 'mineral_specimens';

  static Future<sql.Database>? _database;

  static Future<sql.Database> getDatabase() {
    return _database ??= _openDatabase();
  }

  static Future<sql.Database> _openDatabase() async {
    final dbPath = await sql.getDatabasesPath();

    return sql.openDatabase(
      path.join(dbPath, 'my_minerals.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            species TEXT,
            variety TEXT,
            mineral_class TEXT NOT NULL,
            image_path TEXT,
            formula TEXT,
            hardness TEXT,
            color TEXT,
            crystal_system TEXT,
            country_of_origin TEXT,
            is_favorite INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );
  }

  static Future<List<MineralSpecimen>> getSpecimens() async {
    final db = await getDatabase();

    final data = await db.query(_tableName, orderBy: 'id DESC');

    return data.map((item) => MineralSpecimen.fromMap(item)).toList();
  }

  static Future<int> insertSpecimen(MineralSpecimen specimen) async {
    final db = await getDatabase();

    final data = specimen.toMap();
    data.remove('id');

    return db.insert(_tableName, data);
  }

  static Future<void> updateSpecimen(MineralSpecimen specimen) async {
    final db = await getDatabase();

    final data = specimen.toMap();
    data.remove('id');

    await db.update(
      _tableName,
      data,
      where: 'id = ?',
      whereArgs: [specimen.id],
    );
  }

  static Future<void> deleteSpecimen(int id) async {
    final db = await getDatabase();

    await db.delete(_tableName, where: 'id = ?', whereArgs: [id]);
  }
}
