abstract class SessionAudio {
  Future<void> playLoop(String asset);
  Future<void> pause();
  Future<void> resume();
  Future<void> dispose();
}
