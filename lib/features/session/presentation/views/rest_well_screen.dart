import 'dart:async';
import 'package:flutter/material.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';

/// Screen 14 - "Rest well". Counts down 5 minutes and the screen slowly
/// fades to dark. (Back button stays on top so the user can leave.)
class RestWellScreen extends StatefulWidget {
  const RestWellScreen({super.key});

  @override
  State<RestWellScreen> createState() => _RestWellScreenState();
}

class _RestWellScreenState extends State<RestWellScreen> {
  static const int _fadeSeconds = 5 * 60;
  Timer? _timer;
  int _elapsed = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_elapsed >= _fadeSeconds) {
        _timer?.cancel();
        return;
      }
      setState(() => _elapsed++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fade = 0.92 * (_elapsed / _fadeSeconds);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/rest_well.jpg',
            children: (d) => [
              d.image('assets/img/moon_crescent.png',
                  x: 337.4, y: 154.2, w: 152.2, h: 189.8, pin: Pin.top),
              d.text(
                'Rest well',
                cy: 515,
                fs: 125,
                style: AppText.heading(1).copyWith(height: 1.0),
              ),
              d.text(
                'Your screen will fade out softly.',
                cy: 628,
                fs: 34,
                style: AppText.body(1, color: AppColors.ink),
              ),
              d.text(
                'Give yourself 15 minutes to sleep well,\nand do nothing after that.',
                cy: 763,
                fs: 32,
                lines: 2,
                style: AppText.body(1, color: AppColors.ink),
              ),
              d.image('assets/img/lavender_tall.png',
                  x: 0, y: 839.7, w: 254.2, h: 600, pin: Pin.bottom),
              d.image('assets/img/wave_lilac.png',
                  x: 84.4, y: 1148, w: 726, h: 291.7, pin: Pin.bottom),
            ],
          ),
          // Slow fade to dark
          IgnorePointer(
            child: ColoredBox(
              color: Colors.black.withAlpha((fade * 255).round()),
            ),
          ),
          const BackCircle(),
        ],
      ),
    );
  }
}
