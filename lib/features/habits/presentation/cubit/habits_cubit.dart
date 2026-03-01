import 'package:clean_arch_youtube/features/habits/domain/usecases/get_habits.dart';
import 'package:clean_arch_youtube/features/habits/presentation/cubit/habits_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HabitsCubit extends Cubit<HabitsState> {
  final GetHabits _getHabits;
  HabitsCubit(this._getHabits) : super(HabitInitial());

  Future<void> loadHabits() async {
    emit(HabitsLoading());

    try {
      final habits = await _getHabits();
      emit(HabitsLoaded(habits));
    } catch (e) {
      emit(HabitsError("Erro ao carregar hábitos"));
    }
  }
}
