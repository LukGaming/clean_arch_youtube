import 'package:clean_arch_youtube/features/habits/domain/entities/habit_entity.dart';

abstract class HabitsState {
  const HabitsState();
}

class HabitInitial extends HabitsState {}

class HabitsLoading extends HabitsState {}

class HabitsLoaded extends HabitsState {
  final List<HabitEntity> habits;

  const HabitsLoaded(this.habits);
}

class HabitsError extends HabitsState {
  final String message;

  HabitsError(this.message);
}
