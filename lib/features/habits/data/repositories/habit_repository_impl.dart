import 'package:clean_arch_youtube/features/habits/data/datasources/habit_local_datasource.dart';
import 'package:clean_arch_youtube/features/habits/data/models/habit_model.dart';
import 'package:clean_arch_youtube/features/habits/domain/entities/habit_entity.dart';
import 'package:clean_arch_youtube/features/habits/domain/repositories/habit_repository.dart';

class HabitRepositoryImpl implements HabitRepository {
  final HabitLocalDatasource _dataSource;

  const HabitRepositoryImpl(this._dataSource);

  @override
  Future<void> createHabit(HabitEntity habit) async {
    final model = HabitModel(
      id: habit.id,
      title: habit.title,
      createdAt: habit.createdAt,
    );

    await _dataSource.insertHabit(model.toMap());
  }

  @override
  Future<void> deleteHabit(String id) async {
    await _dataSource.deleteHabit(id);
  }

  @override
  Future<List<HabitEntity>> getHabits() async {
    final maps = await _dataSource.getHabits();

    final mapModels = maps.map((map) => HabitModel.fromMap(map)).toList();

    return mapModels
        .map(
          (model) => HabitEntity(
            id: model.id,
            title: model.title,
            createdAt: model.createdAt,
          ),
        )
        .toList();
  }

  @override
  Future<void> updateHabit(HabitEntity habit) async {
    final model = HabitModel(
      id: habit.id,
      title: habit.title,
      createdAt: habit.createdAt,
    );
    await _dataSource.updateHabit(model.toMap());
  }
}
