class Exercise {
  final String id;
  final String name;
  final String description;
  final int duration; // seconds
  final String difficulty;

  Exercise({
    required this.id,
    required this.name,
    required this.description,
    required this.duration,
    required this.difficulty,
  });

  factory Exercise.fromJson(Map<String, dynamic> j) {
    return Exercise(
      id: j['id'].toString(),
      name: j['name'] ?? '',
      description: j['description'] ?? '',
      duration: (j['duration'] is int) ? j['duration'] : int.tryParse(j['duration']?.toString() ?? '0') ?? 0,
      difficulty: j['difficulty'] ?? 'Unknown',
    );
  }
}
