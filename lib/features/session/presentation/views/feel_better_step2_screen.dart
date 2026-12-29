import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/well_done_screen.dart';

/// Screen 11 - Feel better session, step "2 of 3":
/// "Let yourself feel it"
class FeelBetterStep2Screen extends StatelessWidget {
  const FeelBetterStep2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final poppins = GoogleFonts.poppins(height: 1.42);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/step_beach.jpg',
            children: (d) => [
              d.image('assets/img/arc_corner.png',
                  x: 488.9, y: 0, w: 321, h: 377.2, pin: Pin.top),
              d.image('assets/img/sprig_left.png',
                  x: 0, y: 788, w: 152.2, h: 532.5, pin: Pin.bottom),
              d.text(
                '2 of 3',
                cy: 260,
                fs: 38,
                style: poppins.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.ink,
                ),
              ),
              d.text(
                'Let yourself\nfeel it',
                cy: 456,
                fs: 100,
                lines: 2,
                style: AppText.heading(1),
              ),
              d.panel(
                x: 117.9,
                y: 616.7,
                w: 574.5,
                h: 343.5,
                radius: 64,
                color: const Color(0xCCFFFFFF),
              ),
              d.image('assets/icons/lungs_heart.png',
                  x: 337.4, y: 651.1, w: 135, h: 120.8, fit: BoxFit.contain),
              d.text(
                'Take a slow breath\nand let it settle.',
                cy: 855,
                fs: 36,
                lines: 2,
                width: 520,
                style: poppins.copyWith(color: AppColors.ink),
              ),
              d.button(
                'Next',
                x: 168.7,
                y: 993.9,
                w: 472.5,
                h: 120.8,
                style: poppins.copyWith(fontWeight: FontWeight.w500),
                onTap: () => Navigator.of(context)
                    .push(fadeRoute(const WellDoneScreen())),
              ),
            ],
          ),
          const BackCircle(),
        ],
      ),
    );
  }
}
