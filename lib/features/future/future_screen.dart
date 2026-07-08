import 'package:flutter/material.dart';

class FutureScreen extends StatefulWidget {
  const FutureScreen({super.key});

  @override
  State<FutureScreen> createState() => _FutureScreenState();
}

class _FutureScreenState extends State<FutureScreen> {
  bool _showIntro = false;
  bool _showTimeline = false;

  final List<Map<String, String>> dreams = const [
    {
      'emoji': '✈️',
      'title': 'Our First Trip',
      'subtitle': 'One sunset. Two tickets. A lifetime of memories.'
    },
    {
      'emoji': '🎓',
      'title': 'Higher Studies',
      'subtitle': 'Learning, growing, and celebrating every achievement together.'
    },
    {
      'emoji': '💼',
      'title': 'Our Dream Careers',
      'subtitle': 'Cheering for each other through every milestone.'
    },
    {
      'emoji': '💍',
      'title': 'Engagement',
      'subtitle': 'The promise we already made in our hearts.'
    },
    {
      'emoji': '🏡',
      'title': 'Our Home',
      'subtitle': 'A little home filled with laughter, warmth and love.'
    },
    {
      'emoji': '🌍',
      'title': 'Travelling the World',
      'subtitle': 'Collecting stories from every corner of the world.'
    },
    {
      'emoji': '👴🤍👵',
      'title': 'Growing Old Together',
      'subtitle': 'Still holding hands. Still choosing each other, every day.'
    },
  ];

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  Future<void> _startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _showIntro = true);

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _showTimeline = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0B1F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text('Our Future'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 20),
                AnimatedOpacity(
                  opacity: _showIntro ? 1 : 0,
                  duration: const Duration(milliseconds: 800),
                  child: const Text(
                    'Our story doesn\'t end here...\nIt is only beginning. 💜',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: AnimatedOpacity(
                    opacity: _showTimeline ? 1 : 0,
                    duration: const Duration(milliseconds: 900),
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      itemCount: dreams.length + 1,
                      itemBuilder: (context, index) {
                        if (index == dreams.length) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 40),
                            child: Column(
                              children: [
                                Text(
                                  '∞',
                                  style: TextStyle(
                                    fontSize: 54,
                                    color: Color(0xFFE5D4F5),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 12),
                                Text(
                                  'Together\nTo\nInfinity 💜',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        final dream = dreams[index];
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 18,
                                  height: 18,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFE5D4F5),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                if (index != dreams.length - 1)
                                  Container(
                                    width: 3,
                                    height: 110,
                                    color: const Color(0xFF5E3B76),
                                  ),
                              ],
                            ),
                            const SizedBox(width: 22),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 26),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          dream['emoji']!,
                                          style: const TextStyle(fontSize: 30),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            dream['title']!,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      dream['subtitle']!,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 16,
                                        height: 1.6,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}