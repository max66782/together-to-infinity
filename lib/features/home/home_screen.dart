import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../story/story_screen.dart';
import '../gallery/gallery_screen.dart';
import '../love_letter/love_letter_screen.dart';
import '../music/music_screen.dart';

class HomeButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback? onPressed;

  const HomeButton({
    super.key,
    required this.title,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Row(
              children: [
                Icon(icon),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Hero(
                  tag: 'app_logo',
                  child: SvgPicture.asset(
                    'assets/images/logo.svg',
                    width: 100,
                    height: 100,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Together, To Infinity.',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Every love story has a beginning.\nOurs has no ending.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                const Divider(indent: 30, endIndent: 30),
                const SizedBox(height: 40),
                HomeButton(
                  title: 'Our Story',
                  icon: Icons.menu_book_outlined,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const StoryScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                HomeButton(
                  title: 'Our Memories',
                  icon: Icons.photo_library_outlined,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const GalleryScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                HomeButton(
                  title: 'Love Letter',
                  icon: Icons.mail_outline,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoveLetterScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                const HomeButton(title: 'Time Together (Coming Soon)', icon: Icons.schedule_outlined),
                const SizedBox(height: 16),
                HomeButton(
                  title: 'Our Playlist',
                  icon: Icons.music_note_outlined,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MusicScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                const HomeButton(
                  title: 'Settings (Coming Soon)',
                  icon: Icons.settings_outlined,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
