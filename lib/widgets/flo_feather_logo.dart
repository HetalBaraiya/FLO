import 'package:flutter/material.dart';

/// Vector-drawn Flo feather mark matching the splash and shield screens.
class FloFeatherMark extends StatelessWidget {
  const FloFeatherMark({
    super.key,
    this.size = 132,
    this.color = Colors.white,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _FloFeatherPainter(color: color),
      ),
    );
  }
}

class _FloFeatherPainter extends CustomPainter {
  _FloFeatherPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Main plume silhouette with soft rounded top-right crown and two subtle
    // notches on the upper-left curve, tapering to a curved stem on bottom-left.
    final path = Path()
      // Start at the lower-left curved stem tip
      ..moveTo(w * 0.08, h * 0.80)
      ..quadraticBezierTo(w * 0.19, h * 0.77, w * 0.25, h * 0.70)
      // Upper-left contour with first small feather barb notch
      ..cubicTo(
        w * 0.24,
        h * 0.56,
        w * 0.28,
        h * 0.44,
        w * 0.34,
        h * 0.38,
      )
      ..lineTo(w * 0.38, h * 0.45)
      ..cubicTo(
        w * 0.36,
        h * 0.34,
        w * 0.43,
        h * 0.22,
        w * 0.52,
        h * 0.16,
      )
      ..lineTo(w * 0.53, h * 0.24)
      // Smooth rounded plume crown arching to the right
      ..cubicTo(
        w * 0.58,
        h * 0.10,
        w * 0.78,
        h * 0.03,
        w * 0.88,
        h * 0.17,
      )
      ..cubicTo(
        w * 0.96,
        h * 0.29,
        w * 0.92,
        h * 0.53,
        w * 0.77,
        h * 0.68,
      )
      // Bottom-right feather notches curving back toward the stem
      ..cubicTo(
        w * 0.72,
        h * 0.73,
        w * 0.66,
        h * 0.76,
        w * 0.61,
        h * 0.78,
      )
      ..lineTo(w * 0.64, h * 0.71)
      ..cubicTo(
        w * 0.55,
        h * 0.79,
        w * 0.43,
        h * 0.83,
        w * 0.34,
        h * 0.82,
      )
      ..lineTo(w * 0.38, h * 0.76)
      ..cubicTo(
        w * 0.28,
        h * 0.85,
        w * 0.16,
        h * 0.87,
        w * 0.08,
        h * 0.80,
      )
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _FloFeatherPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

/// Vector-drawn cursive "Flo" wordmark matching the pink splash screen.
class FloWordmark extends StatelessWidget {
  const FloWordmark({
    super.key,
    this.width = 112,
    this.color = Colors.white,
  });

  final double width;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final height = width * 0.52;
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _FloWordmarkPainter(color: color),
      ),
    );
  }
}

class _FloWordmarkPainter extends CustomPainter {
  _FloWordmarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = h * 0.145
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Stylized script "F" top bar
    final fBar = Path()
      ..moveTo(w * 0.07, h * 0.24)
      ..cubicTo(w * 0.18, h * 0.12, w * 0.36, h * 0.10, w * 0.50, h * 0.16);
    canvas.drawPath(fBar, stroke);

    // "F" downstroke curving slightly left at bottom
    final fStem = Path()
      ..moveTo(w * 0.29, h * 0.18)
      ..cubicTo(w * 0.25, h * 0.44, w * 0.21, h * 0.68, w * 0.15, h * 0.86);
    canvas.drawPath(fStem, stroke);

    // "F" crossbar
    final fCross = Path()
      ..moveTo(w * 0.14, h * 0.52)
      ..quadraticBezierTo(w * 0.27, h * 0.47, w * 0.41, h * 0.49);
    canvas.drawPath(fCross, stroke);

    // Tall cursive "l" loop flowing into "o"
    final lPath = Path()
      ..moveTo(w * 0.57, h * 0.14)
      ..cubicTo(w * 0.51, h * 0.38, w * 0.45, h * 0.66, w * 0.47, h * 0.78)
      ..cubicTo(w * 0.48, h * 0.86, w * 0.56, h * 0.85, w * 0.63, h * 0.75);
    canvas.drawPath(lPath, stroke);

    // Rounded tilted "o" with slight top exit curl
    final oRect = Rect.fromCenter(
      center: Offset(w * 0.75, h * 0.66),
      width: w * 0.23,
      height: h * 0.36,
    );
    canvas.save();
    canvas.translate(oRect.center.dx, oRect.center.dy);
    canvas.rotate(-0.18);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: oRect.width,
        height: oRect.height,
      ),
      stroke,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _FloWordmarkPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
