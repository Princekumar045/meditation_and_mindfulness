enum YogaDifficulty {
  beginner,
  intermediate,
  advanced,
}

class YogaPose {
  final String name;
  final Duration duration;
  final String? description;

  YogaPose({
    required this.name,
    required this.duration,
    this.description,
  });
}

class YogaSession {
  final String title;
  final Duration duration;
  final String description;
  final YogaDifficulty difficulty;
  final List<YogaPose> poses;

  YogaSession({
    required this.title,
    required this.duration,
    required this.description,
    required this.difficulty,
    required this.poses,
  });
}
