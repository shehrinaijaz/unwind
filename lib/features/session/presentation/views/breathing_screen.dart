import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:unwind/features/session/presentation/view_models/session_view_model.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/well_done_screen.dart';

/// Screens 7 and 8 - the guided breathing session.
///
/// Screen 7 ("Breathe in  4") is shown while the user breathes in (4 s),
/// screen 8 ("Breathe out  6") while the user breathes out (6 s).
/// The two designs cross-fade into each other, the orb grows and shrinks
/// with the breath, and the timer / progress bar follow the duration that
/// was picked on the "How long do you have?" screen.
class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen>
    with SingleTickerProviderStateMixin {
  static const int _inhaleSeconds = 4;
  static const int _exhaleSeconds = 6;

  late final AnimationController _orb; // 0 = empty lungs, 1 = full lungs
  late final int _total = session.minutes * 60;
  Timer? _timer;

  int _elapsed = 0;
  int _phaseLeft = _inhaleSeconds;
  int _breath = 1;
  bool _inhaling = true;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _orb = AnimationController(vsync: this, value: 0);
    _startPhase();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _orb.dispose();
    super.dispose();
  }

  void _startPhase() {
    _orb.animateTo(
      _inhaling ? 1.0 : 0.0,
      duration: Duration(seconds: _inhaling ? _inhaleSeconds : _exhaleSeconds),
      curve: Curves.easeInOut,
    );
  }

  void _tick() {
    if (!mounted || _finished) return;
    setState(() {
      _elapsed++;
      _phaseLeft--;
      if (_elapsed >= _total) {
        _finish();
        return;
      }
      if (_phaseLeft <= 0) {
        _inhaling = !_inhaling;
        _phaseLeft = _inhaling ? _inhaleSeconds : _exhaleSeconds;
        if (_inhaling) _breath++;
        _startPhase();
      }
    });
  }

  void _finish() {
    _finished = true;
    _timer?.cancel();
    _orb.stop();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        fadeRoute(const WellDoneScreen()),
      );
    });
  }

  String get _timeLeft {
    final left = math.max(0, _total - _elapsed);
    final m = left ~/ 60;
    final s = (left % 60).toString().padLeft(2, '0');
    return '$m:$s left';
  }

  double get _progress => _total == 0 ? 0 : _elapsed / _total;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 800),
            layoutBuilder: (current, previous) => Stack(
              fit: StackFit.expand,
              children: [...previous, if (current != null) current],
            ),
            child: KeyedSubtree(
              key: ValueKey<bool>(_inhaling),
              child: _inhaling ? _inhaleScene() : _exhaleScene(),
            ),
          ),
          const BackCircle(),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------- screen 7
  Widget _inhaleScene() {
    final need = session.need ?? Need.calmDown;
    final serif = AppText.heading(1);

    return DesignCanvas(
      bg: 'assets/bg/rain_breathe.jpg',
      children: (d) => [
        // Top pill: "Calm down"
        d.box(
          x: 202.3,
          y: 68,
          w: 405.8,
          h: 87,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xB3FFFFFF),
              borderRadius: BorderRadius.circular(44 * d.s),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                need.title,
                style: AppText.body(
                  30 * d.s,
                  color: AppColors.ink,
                  weight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),

        // Ring = maximum size of the breathing orb.
        d.box(
          x: 67,
          y: 242,
          w: 676,
          h: 676,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xE6FFFFFF),
                width: 3 * d.s,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0x66FFFFFF),
                  blurRadius: 24 * d.s,
                  spreadRadius: 2 * d.s,
                ),
              ],
            ),
          ),
        ),

        // Breathing orb (grows while breathing in, shrinks while breathing out).
        d.box(
          x: 67.1,
          y: 239.4,
          w: 675.7,
          h: 686.3,
          child: AnimatedBuilder(
            animation: _orb,
            builder: (context, child) => Transform.scale(
              scale: 0.62 + 0.38 * _orb.value,
              child: child,
            ),
            child: Image.asset('assets/img/orb_breathe.png', fit: BoxFit.fill),
          ),
        ),
        d.text(
          'Breathe in',
          cy: 462,
          fs: 68,
          style: serif.copyWith(fontWeight: FontWeight.w500),
        ),
        d.text(
          '$_phaseLeft',
          cy: 655,
          fs: 250,
          style: serif.copyWith(fontWeight: FontWeight.w400, height: 1.0),
        ),

        // Time left + progress
        d.text(
          _timeLeft,
          cy: 1003,
          fs: 56,
          style: serif.copyWith(fontWeight: FontWeight.w500),
        ),
        _bar(
          d,
          x: 117.9,
          y: 1045.6,
          w: 558,
          h: 34.5,
          track: const Color(0x80FFFFFF),
          fill: const Color(0xFFB7A8E8),
        ),

        // Lotus flower (bottom right)
        d.image('assets/img/lotus_flower.png',
            x: 387.4, y: 1080, w: 423, h: 360, pin: Pin.bottom),

        // Breath counter
        _counter(
          d,
          cy: 1208,
          size: 170,
          color: const Color(0xFF6E5FA6),
          style: AppText.body(1, weight: FontWeight.w700),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------- screen 8
  Widget _exhaleScene() {
    final serif = AppText.heading(1);

    return DesignCanvas(
      bg: 'assets/bg/lake_breathe.jpg',
      children: (d) => [
        d.image('assets/img/arch_frame.png',
            x: 16.4, y: 0, w: 777, h: 1080, pin: Pin.top),
        d.image('assets/img/lotus_white.png',
            x: 353.8, y: 33.6, w: 102.8, h: 87, pin: Pin.top),
        d.wordmark(cy: 143, fs: 34, ls: 12),

        d.text(
          'Breathe out',
          cy: 357,
          fs: 88,
          style: serif.copyWith(fontWeight: FontWeight.w700),
        ),
        d.text(
          '$_phaseLeft',
          cy: 520,
          fs: 240,
          style: serif.copyWith(fontWeight: FontWeight.w700, height: 1.0),
        ),

        // Small orb that shrinks while the breath goes out.
        d.box(
          x: 303,
          y: 651.1,
          w: 186.8,
          h: 189.8,
          child: AnimatedBuilder(
            animation: _orb,
            builder: (context, child) => Transform.scale(
              scale: 0.8 + 0.7 * _orb.value,
              child: child,
            ),
            child: Image.asset('assets/img/orb_small.png', fit: BoxFit.fill),
          ),
        ),

        d.text(
          _timeLeft,
          cy: 996,
          fs: 38,
          style: AppText.body(1, color: AppColors.ink),
        ),
        _bar(
          d,
          x: 67.1,
          y: 1028.3,
          w: 658.5,
          h: 51.8,
          track: const Color(0xB3FFFFFF),
          fill: const Color(0xFFA79BE0),
        ),

        d.image('assets/img/wave_soft.png',
            x: 0, y: 1113.6, w: 810, h: 326.3, pin: Pin.bottom),
        d.image('assets/img/branch_white.png',
            x: 67.1, y: 1182.5, w: 135.8, h: 189.8, pin: Pin.bottom),

        _counter(
          d,
          cy: 1166,
          size: 122,
          color: const Color(0xFF7466AE),
          style: AppText.body(1, weight: FontWeight.w300),
        ),
      ],
    );
  }

  // ----------------------------------------------------------------- helpers
  Widget _bar(
    Dc d, {
    required double x,
    required double y,
    required double w,
    required double h,
    required Color track,
    required Color fill,
  }) {
    final radius = BorderRadius.circular(h * d.s / 2);
    return d.box(
      x: x,
      y: y,
      w: w,
      h: h,
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(color: track),
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: math.max(0.05, math.min(1.0, _progress)),
              child: Container(
                decoration: BoxDecoration(color: fill, borderRadius: radius),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _counter(
    Dc d, {
    required double cy,
    required double size,
    required Color color,
    required TextStyle style,
  }) {
    return d.box(
      x: 405 - size / 2,
      y: cy - size / 2,
      w: size,
      h: size,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: [
            BoxShadow(
              color: const Color(0x808D7FD0),
              blurRadius: 30 * d.s,
              spreadRadius: 3 * d.s,
            ),
          ],
        ),
        child: Text(
          '$_breath',
          style: style.copyWith(fontSize: size * 0.46 * d.s, color: Colors.white),
        ),
      ),
    );
  }
}
