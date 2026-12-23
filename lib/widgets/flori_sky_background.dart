import 'package:flutter/material.dart';
import '../theme/flo_theme.dart';

/// Soft lavender-pink sky gradient with white clouds and a subtle pale pink
/// city skyline silhouette at the bottom, matching the Flori intro screens.
class FloriSkyBackground extends StatelessWidget {
  const FloriSkyBackground({
    super.key,
    required this.child,
    this.showSkyline = true,
  });

  final Widget child;
  final bool showSkyline;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            FloColors.skyTop,
            Color(0xFFFBE9F4),
            FloColors.skyBottom,
          ],
          stops: [0.0, 0.45, 1.0],
        ),
      ),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _SkyAndCityPainter(showSkyline: showSkyline),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _SkyAndCityPainter extends CustomPainter {
  const _SkyAndCityPainter({required this.showSkyline});

  final bool showSkyline;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final cloudPaint = Paint()
      ..color = Colors.white.withOpacity(0.85)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Fluffy cloud clusters matching screenshot placement
    _drawCloud(canvas, cloudPaint, Offset(w * 0.16, h * 0.115), w * 0.24);
    _drawCloud(canvas, cloudPaint, Offset(w * 0.78, h * 0.145), w * 0.30);
    _drawCloud(canvas, cloudPaint, Offset(w * 0.87, h * 0.235), w * 0.22);

    if (!showSkyline) return;

    final skylinePaint = Paint()
      ..color = FloColors.skylineTint.withOpacity(0.75)
      ..style = PaintingStyle.fill;

    final groundY = h * 0.74;

    // Soft distant city blocks
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.03, groundY - h * 0.10, w * 0.12, h * 0.10),
        const Radius.circular(6),
      ),
      skylinePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.16, groundY - h * 0.13, w * 0.13, h * 0.13),
        const Radius.circular(6),
      ),
      skylinePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.68, groundY - h * 0.11, w * 0.14, h * 0.11),
        const Radius.circular(6),
      ),
      skylinePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.83, groundY - h * 0.15, w * 0.15, h * 0.15),
        const Radius.circular(6),
      ),
      skylinePaint,
    );

    // Subtle soft bushes / horizon line
    for (var i = 0; i < 11; i++) {
      canvas.drawCircle(
        Offset(w * (i * 0.1 + 0.02), groundY),
        w * 0.07,
        skylinePaint,
      );
    }

    // Soft blush floor band below horizon
    canvas.drawRect(
      Rect.fromLTWH(0, groundY, w, h - groundY),
      Paint()..color = const Color(0xFFFBF0F4),
    );
  }

  void _drawCloud(Canvas canvas, Paint paint, Offset center, double width) {
    final h = width * 0.28;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(center.dx, center.dy + h * 0.3),
            width: width,
            height: h * 0.68,
          ),
          Radius.circular(h * 0.34),
        ),
      );
    canvas.drawPath(path, paint);
    canvas.drawCircle(
      Offset(center.dx - width * 0.18, center.dy),
      h * 0.56,
      paint,
    );
    canvas.drawCircle(
      Offset(center.dx + width * 0.08, center.dy - h * 0.22),
      h * 0.72,
      paint,
    );
    canvas.drawCircle(
      Offset(center.dx + width * 0.28, center.dy + h * 0.06),
      h * 0.44,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _SkyAndCityPainter oldDelegate) {
    return oldDelegate.showSkyline != showSkyline;
  }
}
