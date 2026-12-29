import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:unwind/features/session/presentation/view_models/session_view_model.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/breathing_screen.dart';

/// Screen 6 - "Your calm session is ready"
class CalmReadyScreen extends StatelessWidget {
  const CalmReadyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final need = session.need ?? Need.calmDown;

    final labelStyle = GoogleFonts.raleway(
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
      height: 1.2,
      fontFeatures: AppText.lining,
    );
    final hintStyle = GoogleFonts.raleway(
      fontWeight: FontWeight.w700,
      color: AppColors.inkSoft,
      height: 1.35,
      fontFeatures: AppText.lining,
    );
    final buttonStyle = GoogleFonts.raleway(
      fontWeight: FontWeight.w600,
      height: 1.2,
      fontFeatures: AppText.lining,
    );

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/calm_ready.jpg',
            children: (d) => [
              d.image('assets/img/leaf_outline.png',
                  x: 0, y: 1148, w: 118.5, h: 291.7, pin: Pin.bottom),
              d.image('assets/img/orb_calm.png',
                  x: 202.3, y: 393.6, w: 405.8, h: 395.3),
              d.image('assets/img/lotus.png',
                  x: 371, y: 50.8, w: 68.2, h: 52.5, pin: Pin.top),
              d.wordmark(cy: 117),
              d.text(
                'Your ${need.sessionWord}\nsession is ready',
                cy: 278,
                fs: 85,
                lines: 2,
                style: AppText.heading(1),
              ),
              ...d.infoCard(
                x: 49.9,
                y: 822.5,
                w: 693,
                h: 207,
                icons: const [
                  'assets/icons/lungs.png',
                  'assets/icons/clock_sm.png',
                ],
                labels: [
                  need.title,
                  '${session.minutes} min',
                ],
                labelStyle: labelStyle,
              ),
              d.text(
                'Find a comfortable position\nand let your shoulders drop.',
                cy: 1128,
                fs: 34,
                lines: 2,
                style: hintStyle,
              ),
              d.button(
                'Begin session',
                x: 134.3,
                y: 1199.7,
                w: 541.5,
                h: 120.8,
                style: buttonStyle,
                onTap: () => Navigator.of(context)
                    .push(fadeRoute(const BreathingScreen())),
              ),
            ],
          ),
          const BackCircle(),
        ],
      ),
    );
  }
}
