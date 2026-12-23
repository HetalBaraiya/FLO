import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/flo_theme.dart';
import 'flo_feather_logo.dart';

/// Pink shield with white Flo feather surrounded by interlocking gears,
/// matching the "Privacy first" and "Your body. Your data" screenshots.
class PrivacyShieldIllustration extends StatelessWidget {
  const PrivacyShieldIllustration({
    super.key,
    this.width = 250,
    this.showWordmarkOnShield = false,
  });

  final double width;

  /// When scrolled up in the "Your body. Your data" state, the reference UI
  /// displays the cursive "Flo" wordmark centered above the feather.
  final bool showWordmarkOnShield;

  @override
  Widget build(BuildContext context) {
    final height = width * 0.88;
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(width, height),
            painter: const _GearsAndShieldPainter(),
          ),
          // Feather inside the shield
          Positioned(
            top: height * (showWordmarkOnShield ? 0.36 : 0.34),
            child: FloFeatherMark(
              size: width * 0.26,
              color: Colors.white,
            ),
          ),
          if (showWordmarkOnShield)
            Positioned(
              top: height * 0.23,
              child: FloWordmark(
                width: width * 0.23,
                color: Colors.white,
              ),
            ),
        ],
      ),
    );
  }
}

class _GearsAndShieldPainter extends CustomPainter {
  const _GearsAndShieldPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Interlocking mechanical gears positioned behind the shield
    // Top-left large bronze gear
    _drawGear(
      canvas,
      center: Offset(w * 0.29, h * 0.22),
      outerRadius: w * 0.165,
      innerRadius: w * 0.132,
      holeRadius: w * 0.088,
      teeth: 10,
      color: FloColors.gearDarkBronze,
      rotation: 0.22,
    );

    // Mid-left soft peach/tan gear
    _drawGear(
      canvas,
      center: Offset(w * 0.22, h * 0.45),
      outerRadius: w * 0.095,
      innerRadius: w * 0.074,
      holeRadius: w * 0.044,
      teeth: 8,
      color: FloColors.gearSoftPeach,
      rotation: 0.1,
    );

    // Bottom-left large dusty taupe gear
    _drawGear(
      canvas,
      center: Offset(w * 0.31, h * 0.67),
      outerRadius: w * 0.145,
      innerRadius: w * 0.115,
      holeRadius: w * 0.074,
      teeth: 11,
      color: FloColors.gearDustyTaupe,
      rotation: 0.4,
    );

    // Bottom-left small warm tan accent gear
    _drawGear(
      canvas,
      center: Offset(w * 0.19, h * 0.59),
      outerRadius: w * 0.048,
      innerRadius: w * 0.036,
      holeRadius: w * 0.020,
      teeth: 7,
      color: FloColors.gearWarmTan,
      rotation: 0.3,
    );

    // Top-right warm pale rose gear
    _drawGear(
      canvas,
      center: Offset(w * 0.66, h * 0.30),
      outerRadius: w * 0.105,
      innerRadius: w * 0.082,
      holeRadius: w * 0.054,
      teeth: 9,
      color: FloColors.gearPaleRose,
      rotation: 0.5,
    );

    // Mid-right small peach/tan gear
    _drawGear(
      canvas,
      center: Offset(w * 0.77, h * 0.43),
      outerRadius: w * 0.068,
      innerRadius: w * 0.052,
      holeRadius: w * 0.030,
      teeth: 8,
      color: FloColors.gearSoftPeach,
      rotation: 0.18,
    );

    // Far-right muted bronze small gear
    _drawGear(
      canvas,
      center: Offset(w * 0.81, h * 0.57),
      outerRadius: w * 0.055,
      innerRadius: w * 0.042,
      holeRadius: w * 0.024,
      teeth: 8,
      color: FloColors.gearWarmTan,
      rotation: 0.0,
    );

    // Bottom-right soft rose gear
    _drawGear(
      canvas,
      center: Offset(w * 0.70, h * 0.69),
      outerRadius: w * 0.092,
      innerRadius: w * 0.072,
      holeRadius: w * 0.046,
      teeth: 9,
      color: FloColors.gearPaleRose,
      rotation: 0.35,
    );

    // Shield geometry
    final shieldPath = _buildShieldPath(
      w: w,
      h: h,
      scale: 1.0,
    );
    final innerShieldPath = _buildShieldPath(
      w: w,
      h: h,
      scale: 0.87,
    );

    // Soft pink outer fill
    canvas.drawPath(
      shieldPath,
      Paint()
        ..color = FloColors.shieldPink
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    // Subtle crisp dark ink outline around shield
    canvas.drawPath(
      shieldPath,
      Paint()
        ..color = FloColors.textPrimary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    // Inner bevel outline inside shield
    canvas.drawPath(
      innerShieldPath,
      Paint()
        ..color = const Color(0x55141414)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.15
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    // Subtle lower-right highlight arc for dimension matching screenshot
    final highlightPath = Path()
      ..moveTo(w * 0.33, h * 0.25)
      ..quadraticBezierTo(w * 0.42, h * 0.22, w * 0.50, h * 0.19)
      ..quadraticBezierTo(w * 0.58, h * 0.22, w * 0.67, h * 0.25);
    canvas.drawPath(
      highlightPath,
      Paint()
        ..color = const Color(0x40FFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round,
    );
  }

  Path _buildShieldPath({
    required double w,
    required double h,
    required double scale,
  }) {
    final cx = w * 0.5;
    final cy = h * 0.51;
    final sw = w * 0.46 * scale;
    final sh = h * 0.72 * scale;

    final topPeak = Offset(cx, cy - sh * 0.52);
    final topLeft = Offset(cx - sw * 0.50, cy - sh * 0.36);
    final topRight = Offset(cx + sw * 0.50, cy - sh * 0.36);
    final midLeft = Offset(cx - sw * 0.48, cy + sh * 0.04);
    final midRight = Offset(cx + sw * 0.48, cy + sh * 0.04);
    final bottomPeak = Offset(cx, cy + sh * 0.52);

    return Path()
      ..moveTo(topPeak.dx, topPeak.dy)
      ..quadraticBezierTo(cx - sw * 0.24, cy - sh * 0.40, topLeft.dx, topLeft.dy)
      ..cubicTo(
        cx - sw * 0.51,
        cy - sh * 0.18,
        cx - sw * 0.50,
        cy - sh * 0.06,
        midLeft.dx,
        midLeft.dy,
      )
      ..cubicTo(
        cx - sw * 0.45,
        cy + sh * 0.28,
        cx - sw * 0.22,
        cy + sh * 0.42,
        bottomPeak.dx,
        bottomPeak.dy,
      )
      ..cubicTo(
        cx + sw * 0.22,
        cy + sh * 0.42,
        cx + sw * 0.45,
        cy + sh * 0.28,
        midRight.dx,
        midRight.dy,
      )
      ..cubicTo(
        cx + sw * 0.50,
        cy - sh * 0.06,
        cx + sw * 0.51,
        cy - sh * 0.18,
        topRight.dx,
        topRight.dy,
      )
      ..quadraticBezierTo(cx + sw * 0.24, cy - sh * 0.40, topPeak.dx, topPeak.dy)
      ..close();
  }

  void _drawGear(
    Canvas canvas, {
    required Offset center,
    required double outerRadius,
    required double innerRadius,
    required double holeRadius,
    required int teeth,
    required Color color,
    double rotation = 0,
  }) {
    final path = Path();
    final step = (2 * math.pi) / teeth;

    for (var i = 0; i < teeth; i++) {
      final base = rotation + i * step;
      final a1 = base;
      final a2 = base + step * 0.18;
      final a3 = base + step * 0.48;
      final a4 = base + step * 0.66;

      final p1 = Offset(
        center.dx + math.cos(a1) * innerRadius,
        center.dy + math.sin(a1) * innerRadius,
      );
      final p2 = Offset(
        center.dx + math.cos(a2) * outerRadius,
        center.dy + math.sin(a2) * outerRadius,
      );
      final p3 = Offset(
        center.dx + math.cos(a3) * outerRadius,
        center.dy + math.sin(a3) * outerRadius,
      );
      final p4 = Offset(
        center.dx + math.cos(a4) * innerRadius,
        center.dy + math.sin(a4) * innerRadius,
      );

      if (i == 0) {
        path.moveTo(p1.dx, p1.dy);
      } else {
        path.lineTo(p1.dx, p1.dy);
      }
      path
        ..lineTo(p2.dx, p2.dy)
        ..lineTo(p3.dx, p3.dy)
        ..lineTo(p4.dx, p4.dy);
    }
    path.close();

    // Hollow out the center hole using even-odd fill rule
    path
      ..fillType = PathFillType.evenOdd
      ..addOval(Rect.fromCircle(center: center, radius: holeRadius));

    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _GearsAndShieldPainter oldDelegate) => false;
}
