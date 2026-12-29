
import 'package:flutter/material.dart';
import 'package:unwind/core/theme.dart';

/// Smooth fade transition between screens.
Route<T> fadeRoute<T>(Widget page) => PageRouteBuilder<T>(
pageBuilder: (_, __, ___) => page,
transitionDuration: const Duration(milliseconds: 450),
transitionsBuilder: (_, anim, __, child) =>
FadeTransition(opacity: anim, child: child),
);

/// Pastel gradient background.
class GradientBg extends StatelessWidget {
final List<Color> colors;
final Widget child;

const GradientBg({
super.key,
required this.colors,
required this.child,
});

@override
Widget build(BuildContext context) => Container(
width: double.infinity,
height: double.infinity,
decoration: BoxDecoration(
gradient: LinearGradient(
begin: Alignment.topCenter,
end: Alignment.bottomCenter,
colors: colors,
),
),
child: child,
);
}

/// Lotus icon + letter-spaced "UNWIND".
class LotusLogo extends StatelessWidget {
final double lotusSize;
final double textSize;

const LotusLogo({
super.key,
this.lotusSize = 44,
this.textSize = 22,
});

@override
Widget build(BuildContext context) => Column(
mainAxisSize: MainAxisSize.min,
children: [
Image.asset(
'assets/img/lotus.png',
height: lotusSize,
),
const SizedBox(height: 4),
Padding(
padding: EdgeInsets.only(left: textSize * 0.38),
child: Text(
'UNWIND',
style: AppText.logo(textSize),
),
),
],
);
}

/// Back button (top-left). Isay Stack ke andar use karein.
class BackCircle extends StatelessWidget {
const BackCircle({super.key});

@override
Widget build(BuildContext context) => Positioned(
top: 0,
left: 14,
child: SafeArea(
child: Padding(
padding: const EdgeInsets.only(top: 8),
child: GestureDetector(
behavior: HitTestBehavior.opaque,
onTap: () => Navigator.of(context).maybePop(),
child: Container(
width: 42,
height: 42,
decoration: const BoxDecoration(
shape: BoxShape.circle,
color: Color(0xB3FFFFFF),
),
child: const Icon(
Icons.arrow_back_ios_new_rounded,
size: 18,
color: AppColors.ink,
),
),
),
),
),
);
}

/// Frosted glass card used for options.
class GlassCard extends StatelessWidget {
final Widget child;
final EdgeInsets padding;
final double radius;
final bool selected;
final Gradient? selectedGradient;
final VoidCallback? onTap;

const GlassCard({
super.key,
required this.child,
this.padding = const EdgeInsets.all(14),
this.radius = 20,
this.selected = false,
this.selectedGradient,
this.onTap,
});

@override
Widget build(BuildContext context) => GestureDetector(
onTap: onTap,
child: AnimatedContainer(
duration: const Duration(milliseconds: 220),
padding: padding,
decoration: BoxDecoration(
color: selected && selectedGradient != null
? null
    : AppColors.glass,
gradient: selected ? selectedGradient : null,
borderRadius: BorderRadius.circular(radius),
border: Border.all(
color: selected
? AppColors.selectedBorder
    : AppColors.glassBorder,
width: selected ? 1.5 : 1,
),
boxShadow: const [
BoxShadow(
color: Color(0x1F6E5FA8),
blurRadius: 18,
offset: Offset(0, 6),
),
],
),
child: child,
),
);
}

/// Deep-purple pill button.
class PrimaryButton extends StatelessWidget {
final String label;
final VoidCallback onPressed;
final double width;

const PrimaryButton({
super.key,
required this.label,
required this.onPressed,
this.width = double.infinity,
});

@override
Widget build(BuildContext context) => SizedBox(
width: width,
height: 52,
child: ElevatedButton(
onPressed: onPressed,
style: ElevatedButton.styleFrom(
backgroundColor: AppColors.deepPurple,
foregroundColor: Colors.white,
elevation: 6,
shadowColor: const Color(0x665A4A8C),
shape: const StadiumBorder(),
),
child: Text(
label,
style: AppText.body(
16,
color: Colors.white,
weight: FontWeight.w500,
),
),
),
);
}
