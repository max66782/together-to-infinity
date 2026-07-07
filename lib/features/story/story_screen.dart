import 'package:flutter/material.dart';
import '../../widgets/story_header.dart';
import '../../models/story_chapter.dart';
import '../../widgets/animated_story_chapter_card.dart';

class StoryScreen extends StatefulWidget {
  const StoryScreen({super.key});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> with SingleTickerProviderStateMixin {
  final List<StoryChapter> chapters = [
    StoryChapter(
      icon: Icons.school_outlined,
      title: 'Chapter 1 • We Met at School',
      subtitle: 'Where It All Began',
      description: 'We first met at school. I may not remember the exact date, but I will always remember that you wished me good luck before my JEE exam.',
      imagePath: 'assets/images/school.jpg',
      location: 'School',
      date: 'Before JEE',
      quote: 'Every beautiful story begins with a simple hello.',
    ),
    StoryChapter(
      icon: Icons.chat_outlined,
      title: 'Chapter 2 • Finding Each Other Again',
      subtitle: 'College Days',
      description: 'After school, we took admission into our respective colleges and reconnected through WhatsApp and Instagram. Slowly, our conversations became the best part of every day.',
      imagePath: 'assets/images/college.jpg',
      location: 'College Days',
      date: 'September 2023',
      quote: 'Distance could not stop two hearts from finding each other again.',
    ),
    StoryChapter(
      icon: Icons.thunderstorm_outlined,
      title: 'Chapter 3 • The Fight That Tested Us',
      subtitle: 'A Friendship Tested',
      description: 'Before our relationship began, we had a difficult phase that tested our friendship and helped us understand how much we meant to each other.',
      imagePath: 'assets/images/friendship.jpg',
      location: 'Friendship Tested',
      date: 'Before Our Relationship',
      quote: 'Every storm taught us how much we meant to each other.',
    ),
    StoryChapter(
      icon: Icons.call_outlined,
      title: 'Chapter 4 • The Call That Changed Everything',
      subtitle: 'The Confession',
      description: 'During my final semester at IIT Roorkee, I called you from Roorkee to Bareilly and confessed that my feelings had grown beyond friendship.',
      imagePath: 'assets/images/confession.jpg',
      location: 'Roorkee to Bareilly',
      date: 'Final Semester',
      quote: 'Sometimes courage begins with one phone call.',
    ),
    StoryChapter(
      icon: Icons.favorite,
      title: 'Chapter 5 • The Day You Chose Us',
      subtitle: '28 July 2024 • Bareilly',
      description: 'After my convocation, we met in Bareilly on 28 July 2024. You had decorated the hotel room and surprised me with a proposal that changed our lives forever.',
      imagePath: 'assets/images/proposal.jpg',
      location: 'Bareilly',
      date: '28 July 2024',
      quote: 'The room was decorated, but your yes changed my life forever.',
    ),
  ];

  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF120C24),
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF120C24),
                    Color(0xFF21143D),
                    Color(0xFF120C24),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            IgnorePointer(
              child: Stack(
                children: [
                  Positioned(
                    top: 80,
                    right: -40,
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.pinkAccent.withOpacity(0.08),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 320,
                    left: -50,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.purpleAccent.withOpacity(0.06),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 120,
                    right: -30,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.03),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 12,
              left: 12,
              child: Material(
                color: Colors.white.withOpacity(0.08),
                shape: const CircleBorder(),
                child: InkWell(
                  borderRadius: BorderRadius.circular(30),
                  onTap: () => Navigator.pop(context),
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            FadeTransition(
              opacity: _fadeAnimation,
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  const StoryHeader(),
                  ...List.generate(
                    chapters.length,
                    (index) => AnimatedStoryChapterCard(
                      index: index,
                      icon: chapters[index].icon,
                      title: chapters[index].title,
                      subtitle: chapters[index].subtitle,
                      description: chapters[index].description,
                      imagePath: chapters[index].imagePath,
                      location: chapters[index].location,
                      date: chapters[index].date,
                      quote: chapters[index].quote,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}