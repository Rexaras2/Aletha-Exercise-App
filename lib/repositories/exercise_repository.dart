import 'package:aletha_exercise_app/models/exercise_model.dart';
import 'package:aletha_exercise_app/services/api_service.dart';

class ExerciseRepository {
  final ApiService apiService;
  ExerciseRepository({required this.apiService});

  Future<List<Exercise>> getExercises() async {
    final raw = await apiService.fetchWorkouts();
    print('checking raw,, : $raw');
    return raw.map((e) => Exercise.fromJson(e)).toList();
  }
}
