import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aletha_exercise_app/blocs/exercise/exercise_bloc.dart';
import 'package:aletha_exercise_app/repositories/exercise_repository.dart';
import 'package:aletha_exercise_app/services/api_service.dart';
import 'package:aletha_exercise_app/ui/screens/home_screen.dart';

import 'blocs/exercise/exercise_event.dart';

void main() {
  final apiService = ApiService();
  final repo = ExerciseRepository(apiService: apiService);

  runApp(MyApp(repository: repo));
}

class MyApp extends StatelessWidget {
  final ExerciseRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repository,
      child: BlocProvider(
        create: (_) => ExerciseBloc(repository: repository)..add(ExerciseRequested()),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Aletha Exercise App',
          theme: ThemeData(primarySwatch: Colors.blue),
          home: HomeScreen(),
        ),
      ),
    );
  }
}
