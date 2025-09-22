import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'timer_event.dart';
import 'timer_state.dart';

class TimerBloc extends Bloc<TimerEvent, TimerState> {
  Timer? _ticker;
  int? _totalDuration;
  TimerBloc(): super(TimerInitial()) {
    on<TimerStarted>(_onStarted);
    on<TimerTicked>(_onTicked);
    on<TimerFinished>(_onFinished);
  }

  void _onStarted(TimerStarted event, Emitter<TimerState> emit) {
    _ticker?.cancel();
    int remaining = event.seconds;
    _totalDuration = event.seconds;
    emit(TimerRunInProgress(remaining));
    _ticker = Timer.periodic(Duration(seconds:1), (t) {
      remaining -= 1;
      if (remaining <= 0) {
        add(TimerFinished(event.seconds ?? 0));
        _ticker?.cancel();
      } else {
        add(TimerTicked(remaining));
      }
    });
  }

  void _onTicked(TimerTicked event, Emitter<TimerState> emit) {
    emit(TimerRunInProgress(event.remaining));
  }

  void _onFinished(TimerFinished event, Emitter<TimerState> emit) {
    emit(TimerRunComplete(totalDuration: _totalDuration ?? 0));
  }


  @override
  Future<void> close() {
    _ticker?.cancel();
    return super.close();
  }
}
