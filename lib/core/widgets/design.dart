import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:unwind/core/theme.dart';

/// Size of one page in the design PDF (points). All coordinates used by the
/// screens 6-10 come straight from the PDF, so the layout matches the design.
const double kDesignW = 810;
const double kDesignH = 1440;

/// Where an element is anchored when the phone is taller than the design.
enum Pin { top, center, bottom }

/// Converts "design PDF" coordinates into real screen coordinates.
class Dc {
  final double width;
  final double height;

  /// Uniform size scale (used for widths, heights, font sizes).
  final double s;

  /// Vertical position scale (stretches positions on tall phones).
  final double sy;

  /// Left offset used to centre the design horizontally.
  final double ox;

  const Dc._(this.width, this.height, this.s, this.sy, this.ox);

  factory Dc.of(double w, double h) {
    final sx = w / kDesignW;
    final sy = h / kDesignH;
    final s = math.min(sx, sy);
    return Dc._(w, h, s, sy, (w - kDesignW * s) / 2);
  }

  double x(double dx) => ox + dx * s;

  double _top(double y, double h, Pin pin) => switch (pin) {
        Pin.top => y * sy,
        Pin.center => (y + h / 2) * sy - h * s / 2,
        Pin.bottom => height - (kDesignH - (y + h)) * sy - h * s,
      };

  /// Items whose edge is closer than this (design px) to the left / right
  /// edge of the design are treated as "touching" that edge of the screen.
  static const double _edgeT = 40;

  /// Horizontal position and width of an element.
  ///
  /// On a window that is wider than the design (the design is scaled by the
  /// height, so there is empty space on both sides) an element that touches
  /// the left or right edge of the design is moved to the real screen edge,
  /// and an element that touches BOTH edges (waves, frames) is stretched
  /// over the whole width. This way no side of the screen is left empty.
  (double, double) _hSpan(double x, double w, bool snap) {
    if (!snap) return (this.x(x), w * s);
    final leftGap = x;
    final rightGap = kDesignW - (x + w);
    final nearL = leftGap <= _edgeT;
    final nearR = rightGap <= _edgeT;
    if (nearL && nearR) {
      return (leftGap * s, math.max(w * s, width - (leftGap + rightGap) * s));
    }
    if (nearL) return (leftGap * s, w * s);
    if (nearR) return (width - rightGap * s - w * s, w * s);
    return (this.x(x), w * s);
  }

  /// Any widget placed at a design position.
  Positioned box({
    required double x,
    required double y,
    required double w,
    required double h,
    Pin pin = Pin.center,
    bool snap = false,
    required Widget child,
  }) {
    final (left, boxW) = _hSpan(x, w, snap);
    return Positioned(
      left: left,
      top: _top(y, h, pin),
      width: boxW,
      height: h * s,
      child: child,
    );
  }

  /// An image asset placed at a design position. Images that touch the left
  /// or right edge of the design are snapped to the screen edge (see
  /// [_hSpan]), so nothing floats away from the border on wide windows.
  Positioned image(
    String asset, {
    required double x,
    required double y,
    required double w,
    required double h,
    Pin pin = Pin.center,
    BoxFit fit = BoxFit.fill,
    double opacity = 1,
    bool snap = true,
  }) {
    Widget img = Image.asset(asset, fit: fit);
    if (opacity < 1) img = Opacity(opacity: opacity, child: img);
    return box(x: x, y: y, w: w, h: h, pin: pin, snap: snap, child: img);
  }

  /// Centred text. [cy] is the vertical centre of the whole text block.
  Positioned text(
    String t, {
    required double cy,
    required double fs,
    required TextStyle style,
    double cx = 405,
    double width = 760,
    int lines = 1,
    double ls = 0,
  }) {
    final h = fs * (style.height ?? 1.2) * lines + 8;
    return Positioned(
      left: x(cx - width / 2),
      top: cy * sy - h * s / 2,
      width: width * s,
      height: h * s,
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            t,
            textAlign: TextAlign.center,
            style: style.copyWith(
              fontSize: fs * s,
              letterSpacing: ls == 0 ? style.letterSpacing : ls * s,
            ),
          ),
        ),
      ),
    );
  }

  /// Left-aligned text starting at design x.
  Positioned textLeft(
    String t, {
    required double x,
    required double cy,
    required double fs,
    required TextStyle style,
    double width = 400,
  }) {
    final h = fs * (style.height ?? 1.2) + 8;
    return Positioned(
      left: this.x(x),
      top: cy * sy - h * s / 2,
      width: width * s,
      height: h * s,
      child: Align(
        alignment: Alignment.centerLeft,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(t, style: style.copyWith(fontSize: fs * s)),
        ),
      ),
    );
  }

  /// Letter-spaced "UNWIND" wordmark.
  Positioned wordmark({
    required double cy,
    double fs = 32,
    double ls = 10,
    Color? color,
  }) =>
      text(
        'UNWIND',
        cx: 405 + ls / 2,
        cy: cy,
        fs: fs,
        ls: ls,
        style: AppText.heading(1).copyWith(color: color ?? AppColors.ink),
      );

  /// Deep-purple pill button.
  Positioned button(
    String label, {
    required double x,
    required double y,
    required double w,
    required double h,
    required VoidCallback onTap,
    required TextStyle style,
    double fs = 40,
  }) =>
      box(
        x: x,
        y: y,
        w: w,
        h: h,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.deepPurple,
              borderRadius: BorderRadius.circular(h * s / 2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0x665A4A8C),
                  blurRadius: 18 * s,
                  offset: Offset(0, 8 * s),
                ),
              ],
            ),
            child: Text(
              label,
              style: style.copyWith(fontSize: fs * s, color: Colors.white),
            ),
          ),
        ),
      );

  /// Frosted glass panel.
  Positioned panel({
    required double x,
    required double y,
    required double w,
    required double h,
    double radius = 40,
    Color color = AppColors.glass,
    Widget? child,
  }) =>
      box(
        x: x,
        y: y,
        w: w,
        h: h,
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(radius * s),
            border: Border.all(color: AppColors.glassBorder),
            boxShadow: [
              BoxShadow(
                color: const Color(0x2A6E5FA8),
                blurRadius: 24 * s,
                offset: Offset(0, 8 * s),
              ),
            ],
          ),
          child: child,
        ),
      );

  /// The "Need | Minutes" summary card used on the "session is ready"
  /// screens: two equal halves with one divider in the middle.
  List<Widget> infoCard({
    required double x,
    required double y,
    required double w,
    required double h,
    required List<String> icons,
    required List<String> labels,
    required TextStyle labelStyle,
    double iconY = 874.2,
    double labelCy = 993,
    double labelFs = 26,
    double radius = 40,
  }) {
    final n = icons.length;
    final part = w / n;
    return [
      panel(x: x, y: y, w: w, h: h, radius: radius),
      for (var i = 1; i < n; i++)
        box(
          x: x + part * i - 1,
          y: iconY,
          w: 2,
          h: 121,
          child: Container(color: const Color(0x4D9C8BD1)),
        ),
      for (var i = 0; i < n; i++) ...[
        image(
          icons[i],
          x: x + part * (i + 0.5) - 50,
          y: iconY,
          w: 100,
          h: 86,
          fit: BoxFit.contain,
        ),
        text(
          labels[i],
          cx: x + part * (i + 0.5),
          cy: labelCy,
          width: part - 40,
          fs: labelFs,
          style: labelStyle,
        ),
      ],
    ];
  }
}

/// Full-screen background image + children placed with [Dc].
class DesignCanvas extends StatelessWidget {
  final String bg;
  final List<Widget> Function(Dc d) children;

  const DesignCanvas({super.key, required this.bg, required this.children});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, c) {
          final d = Dc.of(c.maxWidth, c.maxHeight);
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(bg, fit: BoxFit.fill),
              ...children(d),
            ],
          );
        },
      );
}
