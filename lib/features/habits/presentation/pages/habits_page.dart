import 'package:clean_arch_youtube/features/habits/data/datasources/habit_local_datasource_impl.dart';
import 'package:clean_arch_youtube/features/habits/data/repositories/habit_repository_impl.dart';
import 'package:clean_arch_youtube/features/habits/domain/usecases/get_habits.dart';
import 'package:clean_arch_youtube/features/habits/presentation/cubit/habits_cubit.dart';
import 'package:clean_arch_youtube/features/habits/presentation/cubit/habits_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HabitsPage extends StatefulWidget {
  const HabitsPage({super.key});

  @override
  State<HabitsPage> createState() => _HabitsPageState();
}

class _HabitsPageState extends State<HabitsPage> {
  final cubit = HabitsCubit(
    GetHabits(HabitRepositoryImpl(HabitLocalDatasourceImpl())),
  );

  @override
  void initState() {
    super.initState();
    cubit.loadHabits();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Meus hábitos")),
      body: BlocBuilder<HabitsCubit, HabitsState>(
        bloc: cubit,
        builder: (context, state) {
          if (state is HabitsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is HabitsLoaded) {
            if (state.habits.isEmpty) {
              return Center(child: Text("Cadastre o primeiro hábito"));
            }

            return ListView.builder(
              itemCount: state.habits.length,
              itemBuilder: (context, index) {
                final habit = state.habits[index];

                return ListTile(title: Text(habit.title));
              },
            );
          }
          if (state is HabitsError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),
    );
  }
}
