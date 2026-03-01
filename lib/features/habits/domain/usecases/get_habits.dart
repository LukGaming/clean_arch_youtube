import 'package:clean_arch_youtube/features/habits/domain/entities/habit_entity.dart';
import 'package:clean_arch_youtube/features/habits/domain/repositories/habit_repository.dart';

class GetHabits {
  final HabitRepository _habitRepository;

  const GetHabits(this._habitRepository);

  Future<List<HabitEntity>> call() async {
    return _habitRepository.getHabits();
  }
}
