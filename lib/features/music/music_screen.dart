import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;
  bool _isLoaded = false;

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _togglePlayback() async {
    if (!_isLoaded) {
      await _player.setAsset('assets/audio/perfect.mp3');
      _isLoaded = true;
    }

    if (_player.playing) {
      await _player.pause();
    } else {
      await _player.play();
    }

    if (!mounted) return;
    setState(() {
      _isPlaying = _player.playing;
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
          'Our Song',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: const Color(0xFF24183B),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFF5E3B76)),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 20,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 70,
                  backgroundColor: Color(0xFF5E3B76),
                  child: Icon(
                    Icons.music_note_rounded,
                    color: Colors.white,
                    size: 70,
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Perfect',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Ed Sheeran',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 28),
                const LinearProgressIndicator(
                  value: 0.35,
                  minHeight: 6,
                  backgroundColor: Color(0xFF3D2C5A),
                  valueColor: AlwaysStoppedAnimation(Color(0xFFE5D4F5)),
                ),
                const SizedBox(height: 36),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Icon(Icons.skip_previous_rounded, color: Colors.white, size: 38),
                    GestureDetector(
                      onTap: _togglePlayback,
                      child: CircleAvatar(
                        radius: 32,
                        backgroundColor: const Color(0xFFE5D4F5),
                        child: Icon(
                          _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                          color: const Color(0xFF24183B),
                          size: 42,
                        ),
                      ),
                    ),
                    const Icon(Icons.skip_next_rounded, color: Colors.white, size: 38),
                  ],
                ),
                const SizedBox(height: 36),
                const Text(
                  'Every time this song plays,\nI will remember us. ❤️',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    height: 1.6,
                    fontStyle: FontStyle.italic,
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