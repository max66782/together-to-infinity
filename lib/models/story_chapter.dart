import 'package:flutter/material.dart';

class StoryChapter {
  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final String imagePath;
  final String location;
  final String date;
  final String quote;

  const StoryChapter({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imagePath,
    required this.location,
    required this.date,
    required this.quote,
  });
}