import 'package:equatable/equatable.dart';

abstract class TimerState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TimerInitial extends TimerState {}

class TimerRunInProgress extends TimerState {
  final int remaining;
  TimerRunInProgress(this.remaining);
  @override
  List<Object?> get props => [remaining];
}

class TimerRunComplete extends TimerState {
  final int totalDuration; // total exercise duration
  TimerRunComplete({required this.totalDuration});

  @override
  List<Object?> get props => [totalDuration];
}
