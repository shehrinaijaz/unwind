import 'package:unwind/features/auth/presentation/auth_screens.dart';
import 'package:unwind/features/auth/presentation/auth_view_model.dart';
import 'package:flutter/material.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/features/session/presentation/views/need_screen.dart';

/// Screen 2 - "A quiet place, just for you"
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _start(BuildContext context) => Navigator.of(context).push(fadeRoute(
      authViewModel.isLoggedIn ? const NeedScreen() : const LoginScreen()));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBg(
        colors: const [
          Color(0xFFCBBDF3),
          Color(0xFFD3CCF6),
          Color(0xFFD7E0F8),
          Color(0xFFCFE4F7),
        ],
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 18),
              const LotusLogo(lotusSize: 40, textSize: 26),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Image.asset('assets/img/moon.png', fit: BoxFit.contain),
                ),
              ),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(22, 0, 22, 22),
                padding: const EdgeInsets.fromLTRB(26, 28, 26, 22),
                decoration: BoxDecoration(
                  color: const Color(0xB3FFFFFF),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: const Color(0xCCFFFFFF)),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x2A6E5FA8), blurRadius: 24, offset: Offset(0, 8)),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('A quiet place,\njust for you',
                        textAlign: TextAlign.center, style: AppText.heading(36)),
                    const SizedBox(height: 14),
                    Text(
                      'Take a short break from stress,\noverthinking, or a busy routine.\nTell us what you need and\nwe will guide you there.',
                      textAlign: TextAlign.center,
                      style: AppText.body(14, color: AppColors.ink),
                    ),
                    const SizedBox(height: 22),
                    PrimaryButton(label: 'Get Started', onPressed: () => _start(context)),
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
