import 'package:flutter/material.dart';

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

class YogaVideo {
  final String title;
  final String thumbnailUrl;
  final Duration duration;
  final String? videoUrl; // Path to animation/video asset

  const YogaVideo({
    required this.title,
    required this.thumbnailUrl,
    required this.duration,
    this.videoUrl,
  });
}

class YogaProgram {
  final String title;
  final String description;
  final Gradient gradient;
  final String imageUrl;
  final List<YogaVideo> videos;

  const YogaProgram({
    required this.title,
    required this.description,
    required this.gradient,
    required this.imageUrl,
    required this.videos,
  });
}
