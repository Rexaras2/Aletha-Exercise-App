import 'package:equatable/equatable.dart';
import 'package:aletha_exercise_app/models/exercise_model.dart';

abstract class ExerciseState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ExerciseInitial extends ExerciseState {}

class ExerciseLoadInProgress extends ExerciseState {}

class ExerciseLoadSuccess extends ExerciseState {
  final List<Exercise> exercises;
  final Set<String> completedIds;

  ExerciseLoadSuccess({required this.exercises, required this.completedIds});

  @override
  List<Object?> get props => [exercises, completedIds];
}

class ExerciseLoadFailure extends ExerciseState {
  final String message;
  ExerciseLoadFailure(this.message);
  @override
  List<Object?> get props => [message];
}
