import 'package:equatable/equatable.dart';

abstract class TimerEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class TimerStarted extends TimerEvent {
  final int seconds;
  TimerStarted(this.seconds);
  @override
  List<Object?> get props => [seconds];
}

class TimerTicked extends TimerEvent {
  final int remaining;
  TimerTicked(this.remaining);
  @override
  List<Object?> get props => [remaining];
}

class TimerFinished extends TimerEvent {
  final int totalDuration;
  TimerFinished(this.totalDuration);

  @override
  List<Object?> get props => [totalDuration];
}
