import 'dart:async';
import 'package:flutter/material.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/features/session/presentation/views/welcome_screen.dart';

/// Screen 1 - UNWIND splash (5 seconds ya tap karne par aage)
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 5000), _next);
  }

  void _next() {
    _timer?.cancel();
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
    fadeRoute(const WelcomeScreen()),
    );

  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
    body: GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: _next,
    child: GradientBg(
    colors: const [
    Color(0xFFE9BFE0),
    Color(0xFFCBB8EE),
    Color(0xFFB7CBF1),
    Color(0xFFA9D8F0),
    ],
    child: Stack(
    fit: StackFit.expand,
    children: [
    // Top wave image
    Positioned(
    top: 0,
    left: 0,
    width: size.width * 0.6,
    child: Opacity(
    opacity: 0.8,
    child: Image.asset(
    'assets/img/wave_top.png',
    ),
    ),
    ),

    // Bottom wave image
    Positioned(
    bottom: 0,
    left: 0,
    right: 0,
    child: Image.asset(
    'assets/img/wave_bottom.png',
    fit: BoxFit.fitWidth,
    ),
    ),

    // Logo, app name, tagline and loading circle
    SafeArea(
    child: Column(
    children: [
    const Spacer(flex: 3),

    // UNWIND logo
    Image.asset(
    'assets/img/moon_splash.png',
    width: size.width * 0.66,
    ),

    const SizedBox(height: 18),

    // App name
    Text(
    'UNWIND',
    style: AppText.heading(size.width * 0.17)
        .copyWith(
    letterSpacing: size.width * 0.012,
    ),
    ),

    const SizedBox(height: 10),

    // Tagline
    Text(
    'Pause. Breathe. Unwind.',
    style: AppText.body(
    15,
    color: AppColors.ink,
    ).copyWith(
    letterSpacing: 2,
    ),
    ),

    const Spacer(flex: 3),

    // Loading circle
    const SizedBox(
    width: 28,
    height: 28,
    child: CircularProgressIndicator(
    strokeWidth: 3,
    valueColor: AlwaysStoppedAnimation<Color>(
    Color(0xFF6F5A8D),
    ),
    ),
    ),

    const SizedBox(height: 25),
    ],
    ),
    ),
    ],
    ),
    ),
    ),
    );

  }
}
