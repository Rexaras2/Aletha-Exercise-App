import 'package:flutter/material.dart';
import 'package:aletha_exercise_app/models/exercise_model.dart';

class ExerciseCard extends StatelessWidget {
  final Exercise exercise;
  final bool completed;
  final VoidCallback onTap;
  const ExerciseCard({super.key, required this.exercise, required this.onTap, this.completed=false});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(exercise.name),
      subtitle: Text('${exercise.duration} sec'),
      trailing: completed ? Icon(Icons.check_circle, color: Colors.green) : null,
      onTap: onTap,
    );
  }
}
