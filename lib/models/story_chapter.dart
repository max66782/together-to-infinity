import 'package:flutter/material.dart';

class StoryChapter {
  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final String imagePath;

  const StoryChapter({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imagePath,
  });
}