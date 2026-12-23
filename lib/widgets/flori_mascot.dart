import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/flo_theme.dart';
import 'flo_feather_logo.dart';

enum FloriPose {
  curious,
  waving,
  cheering,
  clipboard,
}

/// Cute lime-green "Flori" Well-Being Battery mascot drawn in vector shapes,
/// matching all 4 Flori appearances in Image A.
class FloriMascot extends StatelessWidget {
  const FloriMascot({
    super.key,
    required this.pose,
    this.height = 200,
    this.showFeather = true,
  });

  final FloriPose pose;
  final double height;
  final bool showFeather;

  @override
  Widget build(BuildContext context) {
    final width = height * 1.05;
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (showFeather)
            Positioned(
              right: width * 0.14,
              top: height * 0.08,
              child: Transform.rotate(
                angle: 0.45,
                child: FloFeatherMark(
                  size: height * 0.27,
                  color: FloColors.primaryPink,
                ),
              ),
            ),
          CustomPaint(
            size: Size(width, height),
            painter: _FloriPainter(pose: pose),
          ),
        ],
      ),
    );
  }
}

class _FloriPainter extends CustomPainter {
  const _FloriPainter({required this.pose});

  final FloriPose pose;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;

    final bodyWidth = w * 0.42;
    final bodyHeight = h * 0.58;
    final bodyLeft = cx - bodyWidth / 2;
    final bodyTop = h * 0.21;
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(bodyLeft, bodyTop, bodyWidth, bodyHeight),
      Radius.circular(bodyWidth * 0.16),
    );

    final whiteOutline = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.048
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final whiteFill = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Sparkles for cheering pose
    if (pose == FloriPose.cheering) {
      _drawStarburst(
        canvas,
        Offset(w * 0.17, h * 0.22),
        w * 0.055,
        const Color(0xFFF34A7E),
      );
      _drawStarburst(
        canvas,
        Offset(w * 0.23, h * 0.36),
        w * 0.048,
        const Color(0xFFB38CF7),
      );
      _drawBurstBlob(
        canvas,
        Offset(w * 0.78, h * 0.19),
        w * 0.062,
        const Color(0xFFB38CF7),
      );
      _drawStarburst(
        canvas,
        Offset(w * 0.87, h * 0.33),
        w * 0.044,
        const Color(0xFFB38CF7),
      );
      _drawBurstBlob(
        canvas,
        Offset(w * 0.84, h * 0.44),
        w * 0.04,
        const Color(0xFFF34A7E),
      );
    }

    // Little white legs
    final leftLeg = RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - bodyWidth * 0.26, bodyTop + bodyHeight - 4, w * 0.058, h * 0.16),
      const Radius.circular(8),
    );
    final rightLeg = RRect.fromRectAndRadius(
      Rect.fromLTWH(cx + bodyWidth * 0.12, bodyTop + bodyHeight - 4, w * 0.058, h * 0.16),
      const Radius.circular(8),
    );
    canvas.drawRRect(leftLeg, whiteFill);
    canvas.drawRRect(rightLeg, whiteFill);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - bodyWidth * 0.27, bodyTop + bodyHeight + h * 0.15),
        width: w * 0.10,
        height: h * 0.045,
      ),
      whiteFill,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx + bodyWidth * 0.20, bodyTop + bodyHeight + h * 0.15),
        width: w * 0.10,
        height: h * 0.045,
      ),
      whiteFill,
    );

    // Arms (drawn behind/around body depending on pose)
    _drawArms(canvas, w, h, bodyLeft, bodyTop, bodyWidth, bodyHeight, whiteFill);

    // White sticker border behind battery & cap
    final capRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx, bodyTop - h * 0.03),
        width: bodyWidth * 0.42,
        height: h * 0.075,
      ),
      Radius.circular(w * 0.03),
    );
    canvas.drawRRect(capRect, whiteOutline);
    canvas.drawRRect(bodyRect, whiteOutline);

    // Cap metallic silver fill
    canvas.drawRRect(
      capRect,
      Paint()
        ..color = FloColors.floriCapGray
        ..style = PaintingStyle.fill,
    );

    // Battery body gradient fill
    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          FloColors.floriGreenTop,
          FloColors.floriGreenBottom,
        ],
      ).createShader(bodyRect.outerRect);
    canvas.drawRRect(bodyRect, bodyPaint);

    // Subtle light-green glossy vertical highlight on left edge
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          bodyLeft + bodyWidth * 0.08,
          bodyTop + bodyHeight * 0.07,
          bodyWidth * 0.14,
          bodyHeight * 0.86,
        ),
        Radius.circular(bodyWidth * 0.07),
      ),
      Paint()..color = Colors.white.withOpacity(0.28),
    );

    // Top metallic inner collar band
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          bodyLeft,
          bodyTop,
          bodyWidth,
          bodyHeight * 0.11,
        ),
        Radius.circular(bodyWidth * 0.12),
      ),
      Paint()..color = Colors.white.withOpacity(0.72),
    );

    // Cute expressive eyes & smile
    _drawFace(canvas, cx, bodyTop + bodyHeight * 0.44, bodyWidth);

    // Optional clipboard & pencil prop for the reasons checklist header
    if (pose == FloriPose.clipboard) {
      final board = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(bodyLeft + bodyWidth * 0.04, bodyTop + bodyHeight * 0.68),
          width: w * 0.24,
          height: h * 0.30,
        ),
        const Radius.circular(6),
      );
      canvas.save();
      canvas.translate(board.center.dx, board.center.dy);
      canvas.rotate(-0.18);
      final local = Rect.fromCenter(
        center: Offset.zero,
        width: board.width,
        height: board.height,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(local, const Radius.circular(6)),
        Paint()..color = const Color(0xFFA790E4),
      );
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset(0, -local.height * 0.42),
          width: local.width * 0.45,
          height: local.height * 0.16,
        ),
        Paint()..color = const Color(0xFFE0DCEB),
      );
      canvas.restore();

      // Tiny pink pencil on right side
      canvas.save();
      canvas.translate(bodyLeft + bodyWidth * 1.12, bodyTop + bodyHeight * 0.56);
      canvas.rotate(-0.65);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: w * 0.16, height: h * 0.045),
          const Radius.circular(3),
        ),
        Paint()..color = const Color(0xFFF39CB4),
      );
      canvas.restore();
    }
  }

  void _drawArms(
    Canvas canvas,
    double w,
    double h,
    double bodyLeft,
    double bodyTop,
    double bodyWidth,
    double bodyHeight,
    Paint paint,
  ) {
    final stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.055
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    switch (pose) {
      case FloriPose.curious:
        // Left arm bent up thoughtfully near chin
        final leftArm = Path()
          ..moveTo(bodyLeft + 4, bodyTop + bodyHeight * 0.58)
          ..quadraticBezierTo(
            bodyLeft - w * 0.10,
            bodyTop + bodyHeight * 0.80,
            bodyLeft + bodyWidth * 0.24,
            bodyTop + bodyHeight * 0.66,
          );
        canvas.drawPath(leftArm, stroke);
        // Right arm on hip
        final rightArm = Path()
          ..moveTo(bodyLeft + bodyWidth - 4, bodyTop + bodyHeight * 0.56)
          ..quadraticBezierTo(
            bodyLeft + bodyWidth + w * 0.14,
            bodyTop + bodyHeight * 0.68,
            bodyLeft + bodyWidth + w * 0.04,
            bodyTop + bodyHeight * 0.82,
          );
        canvas.drawPath(rightArm, stroke);

      case FloriPose.waving:
        // Left arm down relaxed
        final leftArm = Path()
          ..moveTo(bodyLeft + 4, bodyTop + bodyHeight * 0.54)
          ..quadraticBezierTo(
            bodyLeft - w * 0.10,
            bodyTop + bodyHeight * 0.72,
            bodyLeft - w * 0.12,
            bodyTop + bodyHeight * 0.86,
          );
        canvas.drawPath(leftArm, stroke);
        // Right arm waving up cheerfully
        final rightArm = Path()
          ..moveTo(bodyLeft + bodyWidth - 4, bodyTop + bodyHeight * 0.56)
          ..quadraticBezierTo(
            bodyLeft + bodyWidth + w * 0.16,
            bodyTop + bodyHeight * 0.48,
            bodyLeft + bodyWidth + w * 0.22,
            bodyTop + bodyHeight * 0.28,
          );
        canvas.drawPath(rightArm, stroke);

      case FloriPose.cheering:
        // Both arms raised wide in celebration
        final leftArm = Path()
          ..moveTo(bodyLeft + 4, bodyTop + bodyHeight * 0.54)
          ..quadraticBezierTo(
            bodyLeft - w * 0.16,
            bodyTop + bodyHeight * 0.46,
            bodyLeft - w * 0.24,
            bodyTop + bodyHeight * 0.28,
          );
        final rightArm = Path()
          ..moveTo(bodyLeft + bodyWidth - 4, bodyTop + bodyHeight * 0.54)
          ..quadraticBezierTo(
            bodyLeft + bodyWidth + w * 0.16,
            bodyTop + bodyHeight * 0.46,
            bodyLeft + bodyWidth + w * 0.24,
            bodyTop + bodyHeight * 0.28,
          );
        canvas.drawPath(leftArm, stroke);
        canvas.drawPath(rightArm, stroke);

      case FloriPose.clipboard:
        final leftArm = Path()
          ..moveTo(bodyLeft + 4, bodyTop + bodyHeight * 0.55)
          ..lineTo(bodyLeft - w * 0.08, bodyTop + bodyHeight * 0.68);
        final rightArm = Path()
          ..moveTo(bodyLeft + bodyWidth - 4, bodyTop + bodyHeight * 0.55)
          ..lineTo(bodyLeft + bodyWidth + w * 0.10, bodyTop + bodyHeight * 0.58);
        canvas.drawPath(leftArm, stroke);
        canvas.drawPath(rightArm, stroke);
    }
  }

  void _drawFace(Canvas canvas, double cx, double cy, double bodyWidth) {
    final eyeOffsetX = bodyWidth * 0.20;
    final eyeRadius = bodyWidth * 0.135;

    final white = Paint()..color = Colors.white;
    final dark = Paint()..color = const Color(0xFF1F2224);

    // Eyes
    canvas.drawCircle(Offset(cx - eyeOffsetX, cy), eyeRadius, white);
    canvas.drawCircle(Offset(cx + eyeOffsetX, cy), eyeRadius, white);

    // Pupils
    canvas.drawCircle(
      Offset(cx - eyeOffsetX + 1.5, cy + 1),
      eyeRadius * 0.62,
      dark,
    );
    canvas.drawCircle(
      Offset(cx + eyeOffsetX - 1.5, cy + 1),
      eyeRadius * 0.62,
      dark,
    );

    // Eye highlights
    canvas.drawCircle(
      Offset(cx - eyeOffsetX + 3, cy - 2),
      eyeRadius * 0.22,
      white,
    );
    canvas.drawCircle(
      Offset(cx + eyeOffsetX, cy - 2),
      eyeRadius * 0.22,
      white,
    );

    // Half-lidded playful lids for curious pose
    if (pose == FloriPose.curious) {
      final lidPaint = Paint()..color = const Color(0xFF79D435);
      canvas.drawRect(
        Rect.fromLTWH(
          cx - eyeOffsetX - eyeRadius,
          cy - eyeRadius,
          eyeRadius * 2,
          eyeRadius * 0.85,
        ),
        lidPaint,
      );
      canvas.drawRect(
        Rect.fromLTWH(
          cx + eyeOffsetX - eyeRadius,
          cy - eyeRadius,
          eyeRadius * 2,
          eyeRadius * 0.85,
        ),
        lidPaint,
      );
    }

    // Subtle eyebrows / eyelashes
    final lash = Paint()
      ..color = const Color(0xFF1F2224)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(cx - eyeOffsetX - eyeRadius * 0.9, cy - eyeRadius * 0.35),
      Offset(cx - eyeOffsetX - eyeRadius * 1.25, cy - eyeRadius * 0.55),
      lash,
    );
    canvas.drawLine(
      Offset(cx + eyeOffsetX + eyeRadius * 0.9, cy - eyeRadius * 0.35),
      Offset(cx + eyeOffsetX + eyeRadius * 1.25, cy - eyeRadius * 0.55),
      lash,
    );

    // Smile mouth
    final mouthY = cy + bodyWidth * 0.16;
    final mouthPath = Path()
      ..moveTo(cx - bodyWidth * 0.11, mouthY)
      ..quadraticBezierTo(cx, mouthY + bodyWidth * 0.13, cx + bodyWidth * 0.11, mouthY)
      ..close();
    canvas.drawPath(mouthPath, dark);
  }

  void _drawStarburst(Canvas canvas, Offset c, double r, Color color) {
    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  void _drawBurstBlob(Canvas canvas, Offset c, double r, Color color) {
    final path = Path();
    const points = 8;
    for (var i = 0; i < points * 2; i++) {
      final rad = i.isEven ? r : r * 0.52;
      final angle = i * math.pi / points;
      final pt = Offset(c.dx + math.cos(angle) * rad, c.dy + math.sin(angle) * rad);
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _FloriPainter oldDelegate) {
    return oldDelegate.pose != pose;
  }
}

/// Circular teal "DEVELOPED WITH EXPERTS" badge shown on Flori Intro Screen 2.
class DevelopedWithExpertsBadge extends StatelessWidget {
  const DevelopedWithExpertsBadge({
    super.key,
    this.size = 76,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(4),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: FloColors.expertTeal,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Positioned(
              top: 7,
              child: Text(
                'DEVELOPED',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 6.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.4,
                ),
              ),
            ),
            Container(
              width: size * 0.48,
              height: size * 0.48,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Icon(
                Icons.check_rounded,
                size: size * 0.30,
                color: FloColors.expertTeal,
              ),
            ),
            const Positioned(
              bottom: 7,
              child: Text(
                'WITH EXPERTS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 5.8,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
