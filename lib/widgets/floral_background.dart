import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/flo_theme.dart';

/// Soft off-white background decorated with the exact flat botanical flowers
/// seen in the Flo "Hello," and "#1 female OB-GYN-recommended" screens.
class FloralBackground extends StatelessWidget {
  const FloralBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: FloColors.floralBackground,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const IgnorePointer(
            child: CustomPaint(
              painter: _FloralPatternPainter(),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _FloralPatternPainter extends CustomPainter {
  const _FloralPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final stemPaint = Paint()
      ..color = FloColors.stemInk
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // 1. Top-left pink berry/blossom cluster
    _drawStem(
      canvas,
      stemPaint,
      Offset(w * 0.0, h * 0.16),
      Offset(w * 0.05, h * 0.105),
      Offset(w * 0.10, h * 0.07),
    );
    _drawStem(
      canvas,
      stemPaint,
      Offset(w * 0.03, h * 0.125),
      Offset(w * 0.06, h * 0.11),
      Offset(w * 0.12, h * 0.118),
    );
    _drawBlossomCluster(canvas, Offset(w * 0.10, h * 0.066), w * 0.033);
    _drawBlossomCluster(canvas, Offset(w * 0.04, h * 0.092), w * 0.030);
    _drawBlossomCluster(canvas, Offset(w * 0.125, h * 0.118), w * 0.032);

    // 2. Top-right line-art taupe dandelion flower
    _drawStem(
      canvas,
      stemPaint,
      Offset(w * 0.99, h * 0.15),
      Offset(w * 0.96, h * 0.10),
      Offset(w * 0.945, h * 0.065),
    );
    _drawDandelion(
      canvas,
      Offset(w * 0.945, h * 0.065),
      w * 0.075,
      FloColors.petalTaupe,
      stemPaint,
    );

    // 3. Upper-center peach daisy with dark dot center
    _drawDaisy(
      canvas,
      Offset(w * 0.43, h * 0.185),
      w * 0.078,
      petals: 7,
      petalColor: FloColors.petalPeach,
      centerColor: FloColors.stemInk,
      rotation: 0.25,
    );

    // 4. Mid-left small pale lilac daisy
    _drawDaisy(
      canvas,
      Offset(w * 0.15, h * 0.34),
      w * 0.045,
      petals: 6,
      petalColor: FloColors.petalLilac,
      centerColor: const Color(0xFF7B7375),
      rotation: 0.5,
    );

    // 5. Mid-right pink tulip / bell flower
    _drawStem(
      canvas,
      stemPaint,
      Offset(w * 1.0, h * 0.36),
      Offset(w * 0.92, h * 0.34),
      Offset(w * 0.87, h * 0.315),
    );
    _drawBellFlower(
      canvas,
      Offset(w * 0.865, h * 0.312),
      w * 0.088,
      angle: -0.78,
      color: FloColors.petalHotPink,
      darkDot: true,
    );

    // 6. Lower-left peach bell flower
    _drawStem(
      canvas,
      stemPaint,
      Offset(w * 0.0, h * 0.72),
      Offset(w * 0.08, h * 0.73),
      Offset(w * 0.135, h * 0.72),
    );
    _drawBellFlower(
      canvas,
      Offset(w * 0.135, h * 0.72),
      w * 0.088,
      angle: 1.48,
      color: FloColors.petalPeach,
      darkDot: false,
    );

    // 7. Lower-right soft taupe daisy with dark center
    _drawDaisy(
      canvas,
      Offset(w * 0.785, h * 0.725),
      w * 0.082,
      petals: 6,
      petalColor: FloColors.petalLilac,
      centerColor: FloColors.stemInk,
      rotation: 0.15,
    );

    // 8. Bottom-left small peach dandelion with stem
    _drawStem(
      canvas,
      stemPaint,
      Offset(w * 0.30, h * 0.88),
      Offset(w * 0.34, h * 0.855),
      Offset(w * 0.38, h * 0.835),
    );
    _drawDandelion(
      canvas,
      Offset(w * 0.38, h * 0.835),
      w * 0.056,
      FloColors.petalPeach,
      stemPaint,
    );

    // 9. Bottom-left large pink 6-petal flower on curved stem
    _drawStem(
      canvas,
      stemPaint,
      Offset(w * 0.25, h * 1.0),
      Offset(w * 0.225, h * 0.96),
      Offset(w * 0.20, h * 0.90),
    );
    final leafPaint = Paint()
      ..color = FloColors.stemInk
      ..style = PaintingStyle.fill;
    canvas.save();
    canvas.translate(w * 0.215, h * 0.968);
    canvas.rotate(-0.45);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: w * 0.055,
        height: w * 0.014,
      ),
      leafPaint,
    );
    canvas.restore();
    _drawDaisy(
      canvas,
      Offset(w * 0.20, h * 0.895),
      w * 0.085,
      petals: 6,
      petalColor: FloColors.petalHotPink,
      centerColor: FloColors.petalPeach,
      rotation: 0.3,
    );

    // 10. Bottom-right smaller pink 6-petal flower
    _drawDaisy(
      canvas,
      Offset(w * 0.785, h * 0.915),
      w * 0.068,
      petals: 6,
      petalColor: FloColors.petalHotPink,
      centerColor: FloColors.petalPeach,
      rotation: 0.65,
    );
  }

  void _drawStem(
    Canvas canvas,
    Paint paint,
    Offset start,
    Offset control,
    Offset end,
  ) {
    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);
    canvas.drawPath(path, paint);
  }

  void _drawBlossomCluster(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = FloColors.petalHotPink
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    for (var i = 0; i < 4; i++) {
      final angle = i * math.pi / 2 + 0.3;
      final offset = Offset(
        center.dx + math.cos(angle) * radius * 0.58,
        center.dy + math.sin(angle) * radius * 0.58,
      );
      canvas.drawCircle(offset, radius * 0.52, paint);
    }
    canvas.drawCircle(center, radius * 0.36, paint);
  }

  void _drawDandelion(
    Canvas canvas,
    Offset center,
    double radius,
    Color fillColor,
    Paint linePaint,
  ) {
    final fill = Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawCircle(center, radius * 0.72, fill);

    for (var i = 0; i < 8; i++) {
      final angle = i * math.pi / 4 + 0.15;
      final end = Offset(
        center.dx + math.cos(angle) * radius * 0.85,
        center.dy + math.sin(angle) * radius * 0.85,
      );
      canvas.drawLine(center, end, linePaint);
    }
  }

  void _drawDaisy(
    Canvas canvas,
    Offset center,
    double radius, {
    required int petals,
    required Color petalColor,
    required Color centerColor,
    double rotation = 0,
  }) {
    final petalPaint = Paint()
      ..color = petalColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    for (var i = 0; i < petals; i++) {
      final angle = rotation + (i * 2 * math.pi / petals);
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(0, -radius * 0.54),
          width: radius * 0.48,
          height: radius * 0.92,
        ),
        petalPaint,
      );
      canvas.restore();
    }

    canvas.drawCircle(
      center,
      radius * 0.25,
      Paint()
        ..color = centerColor
        ..isAntiAlias = true,
    );
  }

  void _drawBellFlower(
    Canvas canvas,
    Offset center,
    double radius, {
    required double angle,
    required Color color,
    required bool darkDot,
  }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final path = Path()
      ..moveTo(0, radius * 0.45)
      ..cubicTo(
        -radius * 0.35,
        radius * 0.15,
        -radius * 0.52,
        -radius * 0.28,
        -radius * 0.48,
        -radius * 0.60,
      )
      ..quadraticBezierTo(-radius * 0.18, -radius * 0.35, 0, -radius * 0.68)
      ..quadraticBezierTo(
        radius * 0.18,
        -radius * 0.35,
        radius * 0.48,
        -radius * 0.60,
      )
      ..cubicTo(
        radius * 0.52,
        -radius * 0.28,
        radius * 0.35,
        radius * 0.15,
        0,
        radius * 0.45,
      )
      ..close();

    canvas.drawPath(path, paint);

    if (darkDot) {
      canvas.drawCircle(
        Offset(0, -radius * 0.22),
        radius * 0.10,
        Paint()
          ..color = FloColors.stemInk
          ..isAntiAlias = true,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _FloralPatternPainter oldDelegate) => false;
}
