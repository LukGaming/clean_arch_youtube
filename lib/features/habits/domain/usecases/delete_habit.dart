import 'package:clean_arch_youtube/features/habits/domain/repositories/habit_repository.dart';

class DeleteHabit {
  final HabitRepository _habitRepository;

  const DeleteHabit(this._habitRepository);

  Future<void> call(String id) async {
    await _habitRepository.deleteHabit(id);
  }
}
