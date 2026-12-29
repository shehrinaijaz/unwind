import 'package:flutter/material.dart';
import 'package:unwind/core/theme.dart';
import 'package:unwind/core/widgets/common.dart';
import 'package:unwind/core/widgets/design.dart';
import 'package:unwind/features/session/presentation/views/need_screen.dart';
/// Screen 20 - "How do you feel now?"
class HowFeelScreen extends StatefulWidget {
  const HowFeelScreen({super.key});

  @override
  State<HowFeelScreen> createState() => _HowFeelScreenState();
}

class _HowFeelScreenState extends State<HowFeelScreen> {
  static const _options = [
    ('Much calmer', 'assets/icons/check_ring.png'),
    ('A little better', 'assets/icons/leaf_ring.png'),
    ('About the same', 'assets/icons/waves_ring.png'),
    ('Still heavy', 'assets/icons/cloud_ring.png'),
  ];

  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          DesignCanvas(
            bg: 'assets/bg/how_feel.jpg',
            children: (d) => [
              d.image('assets/img/lotus_pink.png',
                  x: 33.6, y: 1251.4, w: 220.5, h: 188.2, pin: Pin.bottom),
              d.image('assets/img/sprig_gray.png',
                  x: 522.5, y: 959.4, w: 287.2, h: 480.8, pin: Pin.bottom),

              d.image('assets/icons/lotus_ol.png',
                  x: 371, y: 50.8, w: 68.2, h: 52.5, pin: Pin.top),
              d.wordmark(cy: 124, fs: 34, ls: 12),
              d.image('assets/icons/squiggle_sm.png',
                  x: 353.8, y: 150, w: 85.5, h: 35.2, pin: Pin.top,
                  fit: BoxFit.contain),

              d.text(
                'How do you\nfeel now?',
                cy: 305,
                fs: 90,
                lines: 2,
                style: AppText.heading(1),
              ),

              for (var i = 0; i < _options.length; i++)
                _optionCard(d, i, 428 + i * 162),

              d.button(
                'Done',
                x: 117.9,
                y: 1113.6,
                w: 574.5,
                h: 141,
                fs: 46,
                style: AppText.body(1, weight: FontWeight.w500),
                onTap: () => Navigator.of(context).pushAndRemoveUntil(
                  fadeRoute(const NeedScreen()),
                      (route) => route.isFirst,
                ),
              ),
            ],
          ),
          const BackCircle(),
        ],
      ),
    );
  }

  Widget _optionCard(Dc d, int i, double y) {
    final selected = i == _selected;
    final (label, icon) = _options[i];

    Widget iconImage = Image.asset(icon, fit: BoxFit.contain);
    // The "Much calmer" ring is white, so tint it when it is not selected.
    if (i == 0 && !selected) {
      iconImage = ColorFiltered(
        colorFilter:
            const ColorFilter.mode(Color(0xFFB4A8DD), BlendMode.srcIn),
        child: iconImage,
      );
    }

    return d.box(
      x: 117.9,
      y: y,
      w: 574.5,
      h: 148,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => _selected = i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: EdgeInsets.symmetric(horizontal: 16 * d.s),
          decoration: BoxDecoration(
            gradient: selected
                ? const LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [Color(0xFF6B4EA3), Color(0xFF55489A)],
                  )
                : null,
            color: selected ? null : Colors.white,
            borderRadius: BorderRadius.circular(34 * d.s),
            border: Border.all(
              color: selected
                  ? const Color(0xE6FFFFFF)
                  : const Color(0x33FFFFFF),
              width: selected ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0x1F6E5FA8),
                blurRadius: 16 * d.s,
                offset: Offset(0, 6 * d.s),
              ),
            ],
          ),
          child: Row(
            children: [
              SizedBox(width: 108 * d.s, height: 108 * d.s, child: iconImage),
              SizedBox(width: 22 * d.s),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    label,
                    style: AppText.body(
                      40 * d.s,
                      color: selected ? Colors.white : AppColors.ink,
                      weight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
