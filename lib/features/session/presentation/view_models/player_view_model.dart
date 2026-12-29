import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../domain/session_audio.dart';

class PlayerViewModel extends ChangeNotifier {
  PlayerViewModel({required this.audio, required this.asset, required this.total, required this.onFinished});

  final SessionAudio audio;
  final String asset;
  final int total;
  final VoidCallback onFinished;
  int elapsed = 0;
  bool playing = true;
  Timer? _timer;

  void start() {
    audio.playLoop(asset);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!playing) return;
      elapsed++;
      notifyListeners();
      if (elapsed >= total) {
        _timer?.cancel();
        audio.pause();
        onFinished();
      }
    });
  }

  void toggle() {
    playing = !playing;
    playing ? audio.resume() : audio.pause();
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    audio.dispose();
    super.dispose();
  }
}
