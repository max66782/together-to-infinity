import 'package:just_audio/just_audio.dart';

class AudioService {
  AudioService._();

  static final AudioService instance = AudioService._();

  final AudioPlayer player = AudioPlayer();

  bool _loaded = false;

  Future<void> load() async {
    if (_loaded) return;

    await player.setAsset('assets/audio/perfect.mp3');
    _loaded = true;
  }

  Future<void> play() async {
    await load();
    await player.play();
  }

  Future<void> pause() async {
    await player.pause();
  }

  Future<void> seek(Duration position) async {
    await player.seek(position);
  }
}
