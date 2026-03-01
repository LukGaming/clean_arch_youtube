import 'package:clean_arch_youtube/features/habits/domain/entities/habit_entity.dart';

abstract class HabitRepository {
  Future<void> createHabit(HabitEntity habit);
  Future<List<HabitEntity>> getHabits();
  Future<void> updateHabit(HabitEntity habit);
  Future<void> deleteHabit(String id);
}
