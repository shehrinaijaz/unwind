import 'package:flutter/material.dart';
import 'package:unwind/features/session/presentation/view_models/session_view_model.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/feel_better_step_screen.dart';

/// Screen 9 - "Your feel better session is ready"
class FeelBetterReadyScreen extends StatelessWidget {
  const FeelBetterReadyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final need = session.need ?? Need.feelBetter;

    final labelStyle = AppText.body(
      1,
      color: AppColors.ink,
      weight: FontWeight.w500,
    ).copyWith(height: 1.2);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/feel_better_ready.jpg',
            children: (d) => [
              d.image('assets/img/reed_left.png',
                  x: 0, y: 1045.6, w: 203.2, h: 394.5, pin: Pin.bottom),
              d.wordmark(cy: 55, fs: 30, ls: 12),
              d.image('assets/img/squiggle.png',
                  x: 320.2, y: 68, w: 169.5, h: 52.5, pin: Pin.top),
              d.text(
                'Your ${need.sessionWord}\nsession is ready',
                cy: 252,
                fs: 86,
                lines: 2,
                style: AppText.heading(1),
              ),
              d.image('assets/img/orb_sun.png',
                  x: 218.6, y: 376.4, w: 372.8, h: 378),
              ...d.infoCard(
                x: 84.4,
                y: 788,
                w: 641.3,
                h: 207,
                icons: const [
                  'assets/icons/feel_circle.png',
                  'assets/icons/clock_circle.png',
                ],
                labels: [
                  need.title,
                  '${session.minutes} min',
                ],
                labelStyle: labelStyle,
                iconY: 822.5,
                labelCy: 937,
                labelFs: 26,
              ),
              d.button(
                'Begin session',
                x: 84.4,
                y: 1011.1,
                w: 641.3,
                h: 120.8,
                style: AppText.body(1, weight: FontWeight.w600),
                onTap: () => Navigator.of(context)
                    .push(fadeRoute(const FeelBetterStepScreen())),
              ),
            ],
          ),
          const BackCircle(),
        ],
      ),
    );
  }
}
