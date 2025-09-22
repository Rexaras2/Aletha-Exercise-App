import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aletha_exercise_app/models/exercise_model.dart';
import 'package:aletha_exercise_app/blocs/timer/timer_bloc.dart';
import 'package:aletha_exercise_app/blocs/timer/timer_event.dart';
import 'package:aletha_exercise_app/blocs/timer/timer_state.dart';
import 'package:aletha_exercise_app/blocs/exercise/exercise_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../widgets/neon_countdown_widget.dart';

class TimerScreen extends StatelessWidget {
  final Exercise exercise;
  const TimerScreen({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return BlocProvider(
      create: (_) => TimerBloc()..add(TimerStarted(exercise.duration)),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: BlocConsumer<TimerBloc, TimerState>(
          listener: (context, state) {
            if (state is TimerRunComplete) {
              context.read<ExerciseBloc>().markCompleted(exercise.id);

              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => Center(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.06),
                    padding: EdgeInsets.all(width * 0.05),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(width * 0.06),
                      border: Border.all(color: Colors.purpleAccent, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purpleAccent.withOpacity(0.6),
                          blurRadius: width * 0.08,
                          spreadRadius: width * 0.015,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: width * 0.22,
                          width: width * 0.22,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [Colors.greenAccent, Colors.tealAccent],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.greenAccent.withOpacity(0.7),
                                blurRadius: width * 0.1,
                                spreadRadius: width * 0.02,
                              )
                            ],
                          ),
                          child: Icon(Icons.check,
                              size: width * 0.12, color: Colors.black),
                        ),

                        SizedBox(height: height * 0.025),
                        Text(
                          "Workout Complete 🎉",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: width * 0.06,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.015),
                        Text(
                          "You successfully finished ${exercise.name}!",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: width * 0.04,
                          ),
                        ),

                        SizedBox(height: height * 0.03),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.purpleAccent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(width * 0.07),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      vertical: height * 0.02),
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  Navigator.of(context)
                                      .popUntil((route) => route.isFirst);
                                },
                                child: Text(
                                  "Back to Home",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: width * 0.04,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: width * 0.03),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.greenAccent,
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(width * 0.07),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      vertical: height * 0.02),
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          TimerScreen(exercise: exercise),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Repeat",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: width * 0.04,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            int remaining = exercise.duration;
            if (state is TimerRunInProgress) {
              remaining = state.remaining;
            }

            return SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: height * 0.03),
                    child: Column(
                      children: [
                        SvgPicture.asset(
                          "assets/images/alethaLogoWhite.svg",
                          height: width * 0.12,
                          width: width * 0.12,
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        SizedBox(height: height * 0.015),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Hero(
                              tag: "exercise_${exercise.id}",
                              child: CircleAvatar(
                                radius: width * 0.1,
                                backgroundColor: Colors.black,
                                child: Image.asset(
                                  "assets/images/person.png",
                                  height: width * 0.1,
                                  width: width * 0.1,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            SizedBox(width: width * 0.04),
                            Text(
                              exercise.name,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.055,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Center(
                    child: NeonCountdown(
                      remaining: remaining,
                      total: exercise.duration,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: height * 0.05),
                    child: Column(
                      children: [
                        Text(
                          _getMotivation(remaining, exercise.duration),
                          style: TextStyle(
                            fontSize: width * 0.045,
                            color: Colors.white70,
                          ),
                        ),
                        SizedBox(height: height * 0.025),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(width * 0.07),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.06,
                              vertical: height * 0.018,
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          icon: Icon(Icons.stop,
                              color: Colors.white, size: width * 0.05),
                          label: Text(
                            "Stop",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: width * 0.04,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String _getMotivation(int remaining, int total) {
    if (remaining == 0) return "🔥 Done! Amazing effort!";
    if (remaining > total * 0.7) return "💪 Stay strong, you just started!";
    if (remaining > total * 0.3) return "⚡ Keep pushing, you’re halfway!";
    return "🏆 Almost there, finish strong!";
  }
}
