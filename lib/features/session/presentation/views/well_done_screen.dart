import 'package:flutter/material.dart';
import 'package:unwind/features/session/presentation/view_models/session_view_model.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/little_note_screen.dart';

/// Screen 18 - "Well done"
class WellDoneScreen extends StatelessWidget {
  const WellDoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final need = session.need ?? Need.calmDown;
    final ink = AppText.body(1, color: AppColors.ink, weight: FontWeight.w500);
    final line = const Color(0x4D9C8BD1);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/well_done.jpg',
            children: (d) => [
              d.image('assets/img/leaves_lilac.png',
                  x: 0, y: 1028.3, w: 237, h: 411.8, pin: Pin.bottom),

              d.image('assets/img/orb_done.png',
                  x: 235.9, y: 205, w: 321, h: 309.8, pin: Pin.top),
              d.image('assets/icons/check_done.png',
                  x: 337.4, y: 308.3, w: 152.2, h: 120.8, pin: Pin.top),

              d.text('Well done',
                  cy: 650,
                  fs: 120,
                  style: AppText.heading(1).copyWith(height: 1.0)),
              d.text('You took ${session.minutes} minutes for yourself.',
                  cy: 748,
                  fs: 34,
                  style: AppText.body(1, color: AppColors.ink)),

              d.panel(x: 67.1, y: 788, w: 675.7, h: 241.5, radius: 52),
              // One divider in the middle: Need | Minutes
              d.box(
                  x: 404,
                  y: 856.9,
                  w: 2,
                  h: 120.8,
                  child: Container(color: line)),

              d.image('assets/icons/lotus_outline.png',
                  x: 193.3, y: 856.9, w: 85.5, h: 69, fit: BoxFit.contain),
              d.text(need.title,
                  cx: 236, cy: 968, width: 300, fs: 30, style: ink),

              d.text('${session.minutes}',
                  cx: 574, cy: 905, width: 160, fs: 92, style: ink),
              d.text('min',
                  cx: 574, cy: 968, width: 160, fs: 34, style: ink),

              d.button(
                'Continue',
                x: 134.3,
                y: 1130.8,
                w: 524.3,
                h: 138,
                style: AppText.body(1, weight: FontWeight.w500),
                fs: 44,
                onTap: () => Navigator.of(context)
                    .push(fadeRoute(const LittleNoteScreen())),
              ),
            ],
          ),
          const BackCircle(),
        ],
      ),
    );
  }
}
