import 'package:clean_arch_youtube/core/database/app_database.dart';
import 'package:clean_arch_youtube/features/habits/data/datasources/habit_local_datasource.dart';
import 'package:sqflite/sqflite.dart';

class HabitLocalDatasourceImpl implements HabitLocalDatasource {
  Future<Database> get _db async => AppDatabase.instance;
  @override
  Future<void> deleteHabit(String id) async {
    final db = await _db;

    await db.delete("habits", where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<Map<String, dynamic>>> getHabits() async {
    final db = await _db;

    return await db.query("habits");
  }

  @override
  Future<void> insertHabit(Map<String, dynamic> habit) async {
    final db = await _db;

    await db.insert(
      "habits",
      habit,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> updateHabit(Map<String, dynamic> habit) async {
    final db = await _db;
    await db.update("habits", habit, where: "id = ?", whereArgs: [habit["id"]]);
  }
}
