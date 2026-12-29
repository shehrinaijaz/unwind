import 'package:audioplayers/audioplayers.dart';
import '../domain/session_audio.dart';

class AssetAudioPlayer implements SessionAudio {
  final _player = AudioPlayer();

  @override
  Future<void> playLoop(String asset) async {
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.play(AssetSource(asset));
  }

  @override
  Future<void> pause() => _player.pause();
  @override
  Future<void> resume() => _player.resume();
  @override
  Future<void> dispose() => _player.dispose();
}
