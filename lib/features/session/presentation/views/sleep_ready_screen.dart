import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/sleep_player_screen.dart';

class SleepReadyScreen extends StatelessWidget {
  const SleepReadyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/sleep_ready.jpg',
            children: (d) => [
              d.image('assets/img/wisps_left.png',
                  x: 0, y: 360, w: 287.2, h: 429),
              d.image('assets/img/wisps_right.png',
                  x: 590.5, y: 376.4, w: 219.8, h: 327),
              d.image('assets/icons/smile_arc.png',
                  x: 371, y: 33.6, w: 68.2, h: 52.5, pin: Pin.top),
              d.wordmark(cy: 100, fs: 32, ls: 10),
              d.text(
                'Get ready\nto sleep',
                cy: 285,
                fs: 94,
                lines: 2,
                style: AppText.heading(1),
              ),
              d.image('assets/img/orb_moon.png',
                  x: 202.3, y: 410.8, w: 405.8, h: 395.3),
              d.text(
                'Dim your screen\nand get comfortable.',
                cy: 980,
                fs: 36,
                lines: 2,
                style: AppText.body(1, color: AppColors.ink),
              ),
              d.button(
                'Begin session',
                x: 117.9,
                y: 1150,
                w: 574.5,
                h: 138,
                style: GoogleFonts.raleway(
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                  fontFeatures: AppText.lining,
                ),
                onTap: () => Navigator.of(context)
                    .push(fadeRoute(const SleepPlayerScreen())),
              ),
            ],
          ),
          const BackCircle(),
        ],
      ),
    );
  }
}