import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aletha_exercise_app/blocs/exercise/exercise_bloc.dart';
import 'package:aletha_exercise_app/blocs/exercise/exercise_state.dart';
import 'package:aletha_exercise_app/blocs/exercise/exercise_event.dart';
import 'detail_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.black,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "assets/images/alethaLogoWhite.svg",
              height: width * 0.08,
              width: width * 0.08,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: width * 0.02),
            Text(
              'Exercises',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
                fontSize: width * 0.05,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<ExerciseBloc, ExerciseState>(
        builder: (context, state) {
          if (state is ExerciseLoadInProgress) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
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
                  SizedBox(height: height * 0.03),
                  const CircularProgressIndicator(color: Colors.purpleAccent),
                ],
              ),
            );
          } else if (state is ExerciseLoadFailure) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '❌ Failed to load: ${state.message}',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: width * 0.04,
                    ),
                  ),
                  SizedBox(height: height * 0.015),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purpleAccent,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.06,
                        vertical: height * 0.015,
                      ),
                    ),
                    icon: Icon(Icons.refresh, size: width * 0.05),
                    label: Text(
                      'Retry',
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                    onPressed: () =>
                        context.read<ExerciseBloc>().add(ExerciseRequested()),
                  ),
                ],
              ),
            );
          } else if (state is ExerciseLoadSuccess) {
            final exercises = state.exercises;

            if (exercises.isEmpty) {
              return Center(
                child: Text(
                  "No exercises available yet",
                  style: TextStyle(
                    fontSize: width * 0.045,
                    color: Colors.white70,
                  ),
                ),
              );
            }

            return RefreshIndicator(
              color: Colors.purpleAccent,
              backgroundColor: Colors.black,
              onRefresh: () async =>
                  context.read<ExerciseBloc>().add(ExerciseRequested()),
              child: ListView.builder(
                padding: EdgeInsets.all(width * 0.03),
                itemCount: exercises.length,
                itemBuilder: (c, i) {
                  final e = exercises[i];
                  final completed = state.completedIds.contains(e.id);

                  return GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => DetailScreen(exercise: e)),
                    ),
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: height * 0.012),
                      padding: EdgeInsets.all(width * 0.04),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: completed
                              ? [
                            Colors.greenAccent.withOpacity(0.3),
                            Colors.black
                          ]
                              : [
                            Colors.deepPurple.withOpacity(0.3),
                            Colors.black
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(width * 0.045),
                        boxShadow: [
                          BoxShadow(
                            color: completed
                                ? Colors.greenAccent.withOpacity(0.5)
                                : Colors.purpleAccent.withOpacity(0.5),
                            blurRadius: width * 0.04,
                            spreadRadius: width * 0.01,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Hero(
                            tag: "exercise_${e.id}",
                            child: CircleAvatar(
                              radius: width * 0.08,
                              backgroundColor: Colors.black,
                              child: completed
                                  ? Icon(
                                Icons.check_circle,
                                color: Colors.greenAccent,
                                size: width * 0.09,
                              )
                                  : Image.asset(
                                "assets/images/person.png",
                                height: width * 0.09,
                                width: width * 0.09,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          SizedBox(width: width * 0.04),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e.name,
                                  style: TextStyle(
                                    fontSize: width * 0.045,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: height * 0.006),
                                Row(
                                  children: [
                                    Icon(Icons.timer,
                                        color: Colors.white60,
                                        size: width * 0.04),
                                    SizedBox(width: width * 0.01),
                                    Text(
                                      "${e.duration} sec • ${e.difficulty}",
                                      style: TextStyle(
                                        fontSize: width * 0.035,
                                        color: Colors.white60,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios,
                              size: width * 0.04, color: Colors.white54),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
