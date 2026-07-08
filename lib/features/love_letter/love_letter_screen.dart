import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../future/future_screen.dart';

class LoveLetterScreen extends StatefulWidget {
  const LoveLetterScreen({super.key});

  @override
  State<LoveLetterScreen> createState() => _LoveLetterScreenState();
}

class _LoveLetterScreenState extends State<LoveLetterScreen> {
  final String _fullLetter = 'This is where our story will be written...\n\nEvery smile, every laugh, every little fight, every unforgettable memory and every dream that we will achieve together.\n\nI wanted something more than just a gift. I wanted to build something that would stay with us forever.\n\nAnd this is only the beginning...';

  String _displayedLetter = '';
  bool _showSignature = false;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  Future<void> _startTyping() async {
    for (int i = 0; i < _fullLetter.length; i++) {
      await Future.delayed(const Duration(milliseconds: 22));
      if (!mounted) return;
      setState(() {
        _displayedLetter = _fullLetter.substring(0, i + 1);
      });
    }
    if (!mounted) return;
    setState(() {
      _showSignature = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0B1F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Love Letter',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 700),
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: const Color(0xFFFDF8F3),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: const Color(0xFFE5D4F5),
                width: 1.5,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 30,
                  offset: Offset(0, 15),
                ),
                BoxShadow(
                  color: Color(0x22FFFFFF),
                  blurRadius: 8,
                  spreadRadius: -2,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x08FFFFFF),
                    Color(0x00FFFFFF),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                const Center(
                  child: Text(
                    'To My Dearest Poorti ❤️',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5E3B76),
                    ),
                  ),
                ),
                const SizedBox(height: 35),
                const Text(
                  'Dear Poorti,',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  _displayedLetter,
                  style: const TextStyle(
                    fontSize: 18,
                    height: 1.9,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 40),
                AnimatedOpacity(
                  opacity: _showSignature ? 1 : 0,
                  duration: const Duration(milliseconds: 800),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'Forever Yours,\n\nKrishn ❤️',
                          textAlign: TextAlign.right,
                          style: GoogleFonts.greatVibes(
                            fontSize: 34,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF5E3B76),
                            height: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      const Center(
                        child: Text(
                          '✦   ✦   ✦',
                          style: TextStyle(
                            color: Color(0xFFB39DDB),
                            fontSize: 18,
                            letterSpacing: 4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        'P.S.',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF5E3B76),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'The best chapters of our story are still waiting for us.',
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.8,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () {
                            Navigator.of(context).push(
                              PageRouteBuilder(
                                transitionDuration: const Duration(milliseconds: 450),
                                pageBuilder: (context, animation, secondaryAnimation) {
                                  return const FutureScreen();
                                },
                                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                  return FadeTransition(
                                    opacity: CurvedAnimation(
                                      parent: animation,
                                      curve: Curves.easeInOut,
                                    ),
                                    child: child,
                                  );
                                },
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Continue Our Story',
                                  style: GoogleFonts.cormorantGaramond(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF5E3B76),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 20,
                                  color: Color(0xFF5E3B76),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}