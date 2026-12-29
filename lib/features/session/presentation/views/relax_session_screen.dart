import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:unwind/features/session/presentation/view_models/session_view_model.dart';
import 'package:unwind/features/session/data/asset_audio_player.dart';
import 'package:unwind/features/session/presentation/view_models/player_view_model.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/well_done_screen.dart';

/// Screen 17 - the relax session ("Nothing to do. Nothing to fix.").
///
/// The session starts directly on this screen. The progress bar follows the
/// duration that was picked, the round button pauses and resumes the timer.
class RelaxSessionScreen extends StatefulWidget {
  const RelaxSessionScreen({super.key});

  @override
  State<RelaxSessionScreen> createState() => _RelaxSessionScreenState();
}

class _RelaxSessionScreenState extends State<RelaxSessionScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim; // slow floating of the leaves
  late final PlayerViewModel _vm;
  double get _progress => _vm.total == 0 ? 0 : _vm.elapsed / _vm.total;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat();
    _vm = PlayerViewModel(
      audio: AssetAudioPlayer(),
      asset: session.atmosphere.asset,
      total: session.minutes * 60,
      onFinished: () => Navigator.of(context).pushReplacement(fadeRoute(const WellDoneScreen())),
    )..start();
  }

  @override
  void dispose() {
    _vm.dispose();
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: _vm, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          _quietScene(),
          const BackCircle(),
        ],
      ),
    );
  }

  Widget _drift(Dc d, double phase, Widget child) => AnimatedBuilder(
        animation: _anim,
        builder: (context, c) => Transform.translate(
          offset: Offset(
            math.sin((_anim.value + phase) * 2 * math.pi) * 6 * d.s,
            math.cos((_anim.value + phase) * 2 * math.pi) * 10 * d.s,
          ),
          child: c,
        ),
        child: child,
      );

  Widget _quietScene() {
    final pct = (_progress * 100).round();

    return DesignCanvas(
      bg: 'assets/bg/nothing_to_do.jpg',
      children: (d) => [
        d.image('assets/icons/leaf_icon.png',
            x: 371, y: 85.3, w: 68.2, h: 103.5, pin: Pin.top,
            fit: BoxFit.contain),
        d.wordmark(cy: 208, fs: 30, ls: 12),

        d.box(
            x: 556.1,
            y: 187.8,
            w: 169.5,
            h: 156,
            pin: Pin.top,
            child: _drift(d, 0.0,
                Image.asset('assets/img/leaf_fade.png', fit: BoxFit.fill))),
        d.box(
            x: 640.4,
            y: 582.2,
            w: 69,
            h: 69.8,
            child: _drift(d, 0.33,
                Image.asset('assets/img/leaf_small.png', fit: BoxFit.fill))),
        d.box(
            x: 84.4,
            y: 736.4,
            w: 118.5,
            h: 104.2,
            child: _drift(d, 0.66,
                Image.asset('assets/img/leaf_mid.png', fit: BoxFit.fill))),

        d.text(
          'Nothing\nto do.\nNothing\nto fix.',
          cy: 605,
          fs: 100,
          lines: 4,
          width: 600,
          style: AppText.heading(1),
        ),

        d.box(
          x: 151.5,
          y: 907.8,
          w: 423,
          h: 52.5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26 * d.s),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Container(color: const Color(0x99FFFFFF)),
                FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: math.max(0.05, math.min(1.0, _progress)),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26 * d.s),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFB5E3D0), Color(0xFFD3C5F5)],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        d.text('$pct%',
            cx: 634,
            cy: 934,
            width: 120,
            fs: 30,
            style: AppText.body(1, color: AppColors.ink, weight: FontWeight.w500)),

        d.image('assets/img/leaf_big.png',
            x: 539.7, y: 1080, w: 186, h: 188.2, pin: Pin.bottom),

        d.box(
          x: 325,
          y: 1035,
          w: 160,
          h: 160,
          child: GestureDetector(
            onTap: _vm.toggle,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF7C62C4), Color(0xFF5F4AA6)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0x808D7FD0),
                    blurRadius: 28 * d.s,
                    spreadRadius: 3 * d.s,
                  ),
                ],
              ),
              child: Icon(
                _vm.playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: Colors.white,
                size: 92 * d.s,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
