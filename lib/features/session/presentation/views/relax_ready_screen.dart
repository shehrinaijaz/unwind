import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:unwind/features/session/presentation/view_models/session_view_model.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/relax_session_screen.dart';

/// Screen 15 - "Your relax session is ready"
class RelaxReadyScreen extends StatelessWidget {
  const RelaxReadyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final need = session.need ?? Need.relax;

    final labelStyle = GoogleFonts.montserrat(
      fontWeight: FontWeight.w600,
      color: AppColors.ink,
      height: 1.2,
      fontFeatures: AppText.lining,
    );

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/relax_ready.jpg',
            children: (d) => [
              d.image('assets/img/leaf_tl.png',
                  x: 0, y: 16.4, w: 169.5, h: 258, pin: Pin.top),
              d.image('assets/img/lotus_sm.png',
                  x: 353.8, y: 33.6, w: 102.8, h: 69.8, pin: Pin.top),
              d.text(
                'UNWIND',
                cx: 409,
                cy: 118,
                fs: 28,
                ls: 8,
                style: AppText.body(1, color: AppColors.ink,
                    weight: FontWeight.w600),
              ),
              d.text(
                'Your ${need.sessionWord}\nsession is ready',
                cy: 300,
                fs: 86,
                lines: 2,
                style: AppText.heading(1),
              ),
              d.image('assets/img/orb_tree.png',
                  x: 117.9, y: 428, w: 574.5, h: 549.7),
              ...d.infoCard(
                x: 67.1,
                y: 993.9,
                w: 658.5,
                h: 189.8,
                icons: const [
                  'assets/icons/leaf_circle.png',
                  'assets/icons/clock_circle2.png',
                ],
                labels: [
                  need.title,
                  '${session.minutes} min',
                ],
                labelStyle: labelStyle,
                iconY: 1028.3,
                labelCy: 1146,
                labelFs: 24,
              ),
              d.button(
                'Begin session',
                x: 84.4,
                y: 1216.9,
                w: 641.3,
                h: 138,
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                  fontFeatures: AppText.lining,
                ),
                onTap: () => Navigator.of(context)
                    .push(fadeRoute(const RelaxSessionScreen())),
              ),
              d.image('assets/icons/arrow_right.png',
                  x: 624.1, y: 1267.8, w: 68.2, h: 35.2, fit: BoxFit.contain),
            ],
          ),
          const BackCircle(),
        ],
      ),
    );
  }
}
