import 'package:clean_arch_youtube/features/habits/domain/entities/habit_entity.dart';
import 'package:clean_arch_youtube/features/habits/domain/repositories/habit_repository.dart';

class UpdateHabit {
  final HabitRepository _habitRepository;
  const UpdateHabit(this._habitRepository);

  Future<void> call(HabitEntity habit) async {
    await _habitRepository.updateHabit(habit);
  }
}
