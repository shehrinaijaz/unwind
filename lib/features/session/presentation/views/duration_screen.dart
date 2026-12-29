
import 'package:flutter/material.dart';
import 'package:unwind/features/session/presentation/view_models/session_view_model.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/features/session/presentation/views/ready_router.dart';

/// Screen 5 - "How long do you have?"
class DurationScreen extends StatelessWidget {
const DurationScreen({super.key});

static const _items = [
(3, '3 minutes', 'A quick reset', 'assets/icons/clock.png'),
(5, '5 minutes', 'Recommended', 'assets/icons/clock.png'),
(10, '10 minutes', 'A deeper pause', 'assets/icons/leaf.png'),
(15, '15 minutes', 'Take your time', 'assets/icons/sunrise.png'),
];

void _choose(BuildContext context, int minutes) {
// Save the selected duration.
session.setMinutes(minutes);

// Open the "session is ready" screen for the chosen need.
Navigator.of(context).push(
fadeRoute(readyScreenFor(session.need)),
);
}

@override
Widget build(BuildContext context) {
final size = MediaQuery.of(context).size;

return Scaffold(
body: Container(
decoration: const BoxDecoration(
image: DecorationImage(
image: AssetImage('assets/bg/lake.jpg'),
fit: BoxFit.cover,
),
),
child: Stack(
fit: StackFit.expand,
children: [
Positioned(
left: 0,
bottom: 0,
height: size.height * 0.3,
child: Image.asset('assets/img/lavender_left.png'),
),
SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.fromLTRB(24, 14, 24, 20),
child: ListenableBuilder(
listenable: session,
builder: (context, _) => Column(
children: [
Text('UNWIND', style: AppText.logo(15)),
const SizedBox(height: 6),
Image.asset('assets/img/lotus.png', height: 34),
const SizedBox(height: 4),
const SizedBox(height: 8),
const _ProgressBar(total: 7, filled: 3),
const SizedBox(height: 22),
Text(
'How long do\nyou have?',
textAlign: TextAlign.center,
style: AppText.heading(40),
),
const SizedBox(height: 22),

// Select a duration to continue automatically.
for (final d in _items) ...[
_DurationCard(
title: d.$2,
subtitle: d.$1 == session.minutes
? '${d.$3}, selected'
    : d.$3,
icon: d.$1 == session.minutes
? 'assets/icons/check.png'
    : d.$4,
selected: d.$1 == session.minutes,
onTap: () => _choose(context, d.$1),
),
const SizedBox(height: 12),
],
],
),
),
),
),
const BackCircle(),
],
),
),
);
}
}

class _ProgressBar extends StatelessWidget {
final int total;
final int filled;

const _ProgressBar({
required this.total,
required this.filled,
});

@override
Widget build(BuildContext context) => Row(
mainAxisSize: MainAxisSize.min,
children: [
for (var i = 0; i < total; i++)
Container(
width: 24,
height: 3,
margin: const EdgeInsets.symmetric(horizontal: 2),
decoration: BoxDecoration(
color: i < filled
? const Color(0xFFB9A5E6)
    : const Color(0xCCFFFFFF),
borderRadius: BorderRadius.circular(2),
),
),
],
);
}

class _DurationCard extends StatelessWidget {
final String title;
final String subtitle;
final String icon;
final bool selected;
final VoidCallback onTap;

const _DurationCard({
required this.title,
required this.subtitle,
required this.icon,
required this.selected,
required this.onTap,
});

@override
Widget build(BuildContext context) => GlassCard(
onTap: onTap,
selected: selected,
selectedGradient: const LinearGradient(
colors: [
Color(0xFFF1EDFD),
Color(0xFFE9E3FA),
],
),
padding: const EdgeInsets.symmetric(
horizontal: 14,
vertical: 10,
),
child: Row(
children: [
Image.asset(
icon,
width: 48,
height: 48,
),
const SizedBox(width: 16),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
title,
style: AppText.body(
16,
color: AppColors.ink,
),
),
Text(
subtitle,
style: AppText.body(12),
),
],
),
),
],
),
);
}
