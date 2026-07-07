import 'package:flutter/material.dart';
import 'story_chapter_card.dart';

class AnimatedStoryChapterCard extends StatelessWidget {
  final int index;
  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final String imagePath;
  final String location;
  final String date;
  final String quote;

  const AnimatedStoryChapterCard({
    super.key,
    required this.index,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imagePath,
    required this.location,
    required this.date,
    required this.quote,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 700 + (index * 180)),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 40),
            child: child,
          ),
        );
      },
      child: StoryChapterCard(
        icon: icon,
        title: title,
        subtitle: subtitle,
        description: description,
        imagePath: imagePath,
        location: location,
        date: date,
        quote: quote,
      ),
    );
  }
}