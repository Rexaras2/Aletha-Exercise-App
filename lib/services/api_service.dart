import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://68252ec20f0188d7e72c394f.mockapi.io';

  Future<List<dynamic>> fetchWorkouts() async {
    final url = Uri.parse('$baseUrl/dev/workouts');
    final res = await http.get(url).timeout(Duration(seconds: 10));
    if (res.statusCode == 200) {
      return List<dynamic>.from(json.decode(res.body));
    } else {
      throw Exception('Failed to load workouts: \${res.statusCode}');
    }
  }
}
