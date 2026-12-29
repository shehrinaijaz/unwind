import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/rest_well_screen.dart';

class SleepPlayerScreen extends StatefulWidget {
  const SleepPlayerScreen({super.key});

  @override
  State<SleepPlayerScreen> createState() => _SleepPlayerScreenState();
}

class _SleepPlayerScreenState extends State<SleepPlayerScreen> {
  final _player = AudioPlayer();
  bool _playing = true;

  @override
  void initState() {
    super.initState();
    // Audio khatam hone par Rest well page
    _player.onPlayerComplete.listen((_) {
      if (!mounted) return;
      Navigator.of(context)
          .pushReplacement(fadeRoute(const RestWellScreen()));
    });
    _player.play(AssetSource('audio/sleep_meditation.mp3'));
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _toggle() {
    _playing ? _player.pause() : _player.resume();
    setState(() => _playing = !_playing);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/sleep_player.jpg',
            children: (d) => [
              d.image('assets/img/moon_full.png',
                  x: 202.3, y: 102.5, w: 389.2, h: 395.3, pin: Pin.top),
              d.image('assets/img/sparkle_a.png',
                  x: 67.1, y: 85.3, w: 34.5, h: 35.2, pin: Pin.top),
              d.image('assets/img/sparkle_b.png',
                  x: 708.4, y: 68, w: 34.5, h: 35.2, pin: Pin.top),
              d.image('assets/img/sparkle_c.png',
                  x: 657.6, y: 496.9, w: 18, h: 35.2, pin: Pin.top),
              d.text(
                'Let your\nshoulders soften',
                cy: 622,
                fs: 90,
                lines: 2,
                style: AppText.heading(1),
              ),
              d.text(
                'Let the day drift away,\none breath at a time.',
                cy: 820,
                fs: 36,
                lines: 2,
                style: AppText.body(1, color: AppColors.ink),
              ),
              d.box(
                x: 325,
                y: 960,
                w: 160,
                h: 160,
                child: GestureDetector(
                  onTap: _toggle,
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF7C62C4), Color(0xFF5F4AA6)],
                      ),
                    ),
                    child: Icon(
                      _playing
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 92 * d.s,
                    ),
                  ),
                ),
              ),
              d.image('assets/img/wave_leaf.png',
                  x: 0, y: 1199.7, w: 810, h: 224.2, pin: Pin.bottom),
            ],
          ),
          const BackCircle(),
        ],
      ),
    );
  }
}