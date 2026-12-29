import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/feel_better_step2_screen.dart';

/// Screen 10 - Feel better session, step "1 of 3":
/// "Think of one small good thing from today"
class FeelBetterStepScreen extends StatelessWidget {
  const FeelBetterStepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final poppins = GoogleFonts.poppins(height: 1.45);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/beach.jpg',
            children: (d) => [
              d.image('assets/img/swirl.png',
                  x: 0, y: 102.5, w: 321, h: 395.3, pin: Pin.top),
              d.image('assets/img/wave_logo.png',
                  x: 337.4, y: 33.6, w: 135, h: 121.5, pin: Pin.top),
              d.wordmark(cy: 178),

              // Glass card
              d.panel(
                x: 84.4,
                y: 273.9,
                w: 641.3,
                h: 944.3,
                radius: 80,
                color: const Color(0xCCFFFFFF),
              ),
              d.box(
                x: 353.8,
                y: 325.6,
                w: 102.8,
                h: 103.5,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFCFEDEA),
                  ),
                ),
              ),
              d.image('assets/icons/shell_icon.png',
                  x: 371, y: 342.8, w: 68.2, h: 69),
              d.text(
                '1 of 3',
                cy: 497,
                fs: 38,
                style: poppins.copyWith(
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFB9A8E0),
                ),
              ),
              d.text(
                'Think of one\nsmall good thing\nfrom today',
                cy: 676,
                fs: 78,
                lines: 3,
                width: 600,
                style: AppText.heading(1),
              ),
              d.image('assets/img/wave_divider.png',
                  x: 320.2, y: 822.5, w: 152.2, h: 35.2),
              d.text(
                'It can be tiny. A warm drink,\na kind word, a quiet moment.',
                cy: 940,
                fs: 28,
                lines: 2,
                width: 600,
                style: poppins.copyWith(color: AppColors.inkSoft),
              ),
              d.button(
                'Next',
                x: 168.7,
                y: 1028.3,
                w: 472.5,
                h: 120.8,
                style: poppins.copyWith(fontWeight: FontWeight.w500),
                onTap: () => Navigator.of(context)
                    .push(fadeRoute(const FeelBetterStep2Screen())),
              ),

              d.image('assets/img/shell_big.png',
                  x: 0, y: 1182.5, w: 237, h: 257.2, pin: Pin.bottom),
              d.image('assets/img/pebble.png',
                  x: 202.3, y: 1371.1, w: 85.5, h: 69, pin: Pin.bottom),
            ],
          ),
          const BackCircle(),
        ],
      ),
    );
  }
}
