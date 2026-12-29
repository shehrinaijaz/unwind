
import 'package:unwind/features/session/presentation/views/atmosphere_screen.dart';
import 'package:unwind/features/auth/presentation/auth_screens.dart';
import 'package:flutter/material.dart';
import 'package:unwind/features/session/presentation/view_models/session_view_model.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/features/session/presentation/views/duration_screen.dart';
import 'package:unwind/features/session/presentation/views/sleep_ready_screen.dart';
import 'package:unwind/features/auth/presentation/profile.dart';
/// Screen 3 - "What do you need right now?"
class NeedScreen extends StatelessWidget {
const NeedScreen({super.key});

static const _options = [
(
Need.calmDown,
'Calm down',
'Slow breathing to ease the tension',
'assets/icons/cloud.png',
),
(
Need.feelBetter,
'Feel better',
'A gentle lift for your mood',
'assets/icons/sun.png',
),
(
Need.prepareForSleep,
'Prepare for sleep',
'Wind down and drift off',
'assets/icons/moon_icon.png',
),
(
Need.relax,
'Relax',
'Simply rest and be',
'assets/icons/leaf_plant.png',
),
];

void _choose(BuildContext context, Need need) {
  session.setNeed(need);

  Navigator.of(context).push(
    fadeRoute(switch (need) {
      Need.relax => const AtmosphereScreen(),
      Need.prepareForSleep => const SleepReadyScreen(),
      _ => const DurationScreen(),
    }),
  );
}

@override
Widget build(BuildContext context) {
final size = MediaQuery.of(context).size;

return Scaffold(
  floatingActionButton: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        icon: const Icon(Icons.person, color: AppColors.ink),
        onPressed: () =>
            Navigator.of(context).push(fadeRoute(const ProfileScreen())),
      ),
      const LogoutButton(),
    ],
  ),floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
body: GradientBg(
colors: const [
Color(0xFFD2C6F3),
Color(0xFFDCD9F7),
Color(0xFFF6DCD4),
Color(0xFFF4D5CE),
Color(0xFFD9CFEF),
],
child: Stack(
fit: StackFit.expand,
children: [
Positioned(
right: 0,
bottom: 0,
width: size.width * 0.42,
child: Image.asset(
'assets/img/lavender.png',
),
),
SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
child: Column(
children: [
const LotusLogo(
lotusSize: 34,
textSize: 18,
),
const SizedBox(height: 22),
Text(
'What do you need\nright now?',
textAlign: TextAlign.center,
style: AppText.heading(38),
),
const SizedBox(height: 12),
Text(
'Choose one and we will shape\na short session for you.',
textAlign: TextAlign.center,
style: AppText.body(
13.5,
color: AppColors.ink,
),
),
const SizedBox(height: 22),

// Each option opens the next screen when tapped.
for (final o in _options) ...[
_NeedCard(
title: o.$2,
subtitle: o.$3,
icon: o.$4,
onTap: () => _choose(context, o.$1),
),
const SizedBox(height: 12),
],
],
),
),
),

// Back button.
const BackCircle(),
],
),
),
);
}
}

class _NeedCard extends StatelessWidget {
final String title;
final String subtitle;
final String icon;
final VoidCallback onTap;

const _NeedCard({
required this.title,
required this.subtitle,
required this.icon,
required this.onTap,
});

@override
Widget build(BuildContext context) {
return GlassCard(
onTap: onTap,
padding: const EdgeInsets.symmetric(
horizontal: 14,
vertical: 12,
),
child: Row(
children: [
Image.asset(
icon,
width: 54,
height: 54,
),
const SizedBox(width: 16),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
title,
style: AppText.heading(22),
),
const SizedBox(height: 2),
Text(
subtitle,
style: AppText.body(12.5),
),
],
),
),
],
),
);
}
}

