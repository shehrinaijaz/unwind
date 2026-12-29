import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/how_feel_screen.dart';

/// Screen 19 - "Little Note" (tilted paper card with Save / Share).
class LittleNoteScreen extends StatefulWidget {
  const LittleNoteScreen({super.key});

  @override
  State<LittleNoteScreen> createState() => _LittleNoteScreenState();
}

class _LittleNoteScreenState extends State<LittleNoteScreen> {
  static const String _note =
      'You do not have to\nsolve everything\ntonight.\nRest is progress too.';

  // Card footprint in the design PDF.
  static const double _cx = 67.1, _cy = 256.7, _cw = 693, _ch = 823.5;
  static const double _tilt = -4.5 * math.pi / 180;

  bool _saved = false;

  void _share() {
    Clipboard.setData(ClipboardData(text: _note.replaceAll('\n', ' ')));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Note copied. Paste it anywhere to share.'),
          duration: Duration(seconds: 2),
        ),
      );
  }

  /// Places [child] by its centre, in the card's own (tilted) frame.
  Widget _at(Dc d, double ux, double uy, double w, double h, Widget child) =>
      Positioned(
        left: (ux - w / 2 - _cx) * d.s,
        top: (uy - h / 2 - _cy) * d.s,
        width: w * d.s,
        height: h * d.s,
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    final ink = AppText.body(1, color: AppColors.ink, weight: FontWeight.w500);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/little_note.jpg',
            children: (d) => [
              d.text('UNWIND',
                  cy: 140,
                  fs: 78,
                  style: AppText.heading(1).copyWith(height: 1.0)),
              d.image('assets/img/wavy_line.png',
                  x: 33.6, y: 187.8, w: 591, h: 52.5, pin: Pin.top),
              d.image('assets/img/sprig_pink.png',
                  x: 606.9, y: 85.3, w: 135.8, h: 138, pin: Pin.top),

              d.image('assets/img/note_card.png',
                  x: _cx, y: _cy, w: _cw, h: _ch),

              // Everything on the card is tilted together with the paper.
              d.box(
                x: _cx,
                y: _cy,
                w: _cw,
                h: _ch,
                child: Transform.rotate(
                  angle: _tilt,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      _at(
                        d, 414, 377, 460, 80,
                        Center(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'Little Note',
                              style: AppText.heading(56 * d.s)
                                  .copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                      _at(
                        d, 415, 428, 490, 70,
                        Image.asset('assets/img/heart_divider.png',
                            fit: BoxFit.fill),
                      ),
                      _at(
                        d, 418, 631, 560, 300,
                        Center(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              _note,
                              textAlign: TextAlign.center,
                              style: AppText.body(
                                44 * d.s,
                                color: AppColors.ink,
                                weight: FontWeight.w500,
                              ).copyWith(height: 1.45),
                            ),
                          ),
                        ),
                      ),
                      _at(
                        d, 416, 841, 490, 70,
                        Image.asset('assets/img/sprig_divider.png',
                            fit: BoxFit.fill),
                      ),
                      _at(d, 410, 935, 2, 121,
                          Container(color: const Color(0x4D9C8BD1))),

                      // Save
                      _at(
                        d, 244, 950, 200, 150,
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => setState(() => _saved = !_saved),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _saved
                                  ? Icon(Icons.bookmark_rounded,
                                      color: AppColors.ink, size: 56 * d.s)
                                  : Image.asset('assets/icons/bookmark.png',
                                      height: 56 * d.s),
                              SizedBox(height: 8 * d.s),
                              Text(_saved ? 'Saved' : 'Save',
                                  style: ink.copyWith(fontSize: 30 * d.s)),
                            ],
                          ),
                        ),
                      ),

                      // Share
                      _at(
                        d, 556, 950, 200, 150,
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _share,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset('assets/icons/share.png',
                                  height: 56 * d.s),
                              SizedBox(height: 8 * d.s),
                              Text('Share',
                                  style: ink.copyWith(fontSize: 30 * d.s)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              d.image('assets/img/boat_wave.png',
                  x: 151.5, y: 1319.4, w: 658.5, h: 104.2, pin: Pin.bottom),
              d.button(
                'Next',
                x: 185.1,
                y: 1130.8,
                w: 439.5,
                h: 138,
                fs: 44,
                style: AppText.body(1, weight: FontWeight.w600),
                onTap: () => Navigator.of(context)
                    .push(fadeRoute(const HowFeelScreen())),
              ),
            ],
          ),
          const BackCircle(),
        ],
      ),
    );
  }
}
