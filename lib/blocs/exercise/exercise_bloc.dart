import 'package:flutter_bloc/flutter_bloc.dart';
import 'exercise_event.dart';
import 'exercise_state.dart';
import 'package:aletha_exercise_app/repositories/exercise_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ExerciseBloc extends Bloc<ExerciseEvent, ExerciseState> {
  final ExerciseRepository repository;
  static const completedKey = 'completed_exercises';

  ExerciseBloc({required this.repository}) : super(ExerciseInitial()) {
    on<ExerciseRequested>(_onRequested);
  }

  Future<void> _onRequested(ExerciseRequested event, Emitter<ExerciseState> emit) async {
    emit(ExerciseLoadInProgress());
    try {
      final exercises = await repository.getExercises();
      final prefs = await SharedPreferences.getInstance();
      final completed = prefs.getStringList(completedKey) ?? [];
      emit(ExerciseLoadSuccess(exercises: exercises, completedIds: completed.toSet()));
    } catch (e) {
      emit(ExerciseLoadFailure(e.toString()));
    }
  }

  Future<void> markCompleted(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(completedKey) ?? [];
    if (!list.contains(id)) {
      list.add(id);
      await prefs.setStringList(completedKey, list);
    }
    // refresh state
    final current = state;
    if (current is ExerciseLoadSuccess) {
      emit(ExerciseLoadSuccess(exercises: current.exercises, completedIds: list.toSet()));
    }
  }
}
