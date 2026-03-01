import 'package:clean_arch_youtube/features/habits/domain/entities/habit_entity.dart';
import 'package:clean_arch_youtube/features/habits/domain/repositories/habit_repository.dart';

class CreateHabit {
  final HabitRepository _repository;

  const CreateHabit(this._repository);

  Future<void> call(HabitEntity habit) async {
    if (habit.title.trim().isEmpty) {
      throw Exception("Título não pode ser vazio");
    }

    await _repository.createHabit(habit);
  }
}
