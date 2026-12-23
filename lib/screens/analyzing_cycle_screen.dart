import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';

/// Matches Batch 4 Image 2, Screen 1:
/// "Analyzing your cycle..." with calm gray battery surrounded by orbiting
/// pastel rings, accuracy quote, and "Powered by Flo Intelligence" footer.
class AnalyzingCycleScreen extends StatelessWidget {
  const AnalyzingCycleScreen({
    super.key,
    required this.onTapNext,
    this.onBack,
  });

  final VoidCallback onTapNext;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTapNext,
        child: Scaffold(
          backgroundColor: FloColors.white,
          body: SafeArea(
            child: Column(
              children: [
                if (onBack != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8, top: 4),
                      child: IconButton(
                        onPressed: onBack,
                        icon: const Icon(
                          Icons.chevron_left_rounded,
                          size: 30,
                          color: FloColors.textPrimary,
                        ),
                      ),
                    ),
                  )
                else
                  const SizedBox(height: 48),

                const Spacer(flex: 2),

                // Orbiting rings + calm gray battery mascot
                SizedBox(
                  width: 240,
                  height: 210,
                  child: CustomPaint(
                    painter: _AnalyzingOrbitPainter(),
                  ),
                ),

                const SizedBox(height: 24),
                const Text(
                  'Analyzing your cycle...',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 21.5,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.35,
                  ),
                ),
                const SizedBox(height: 14),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 34),
                  child: Text(
                    '90% of members said Flo accurately predicts the\n'
                    'start of their period.*\n'
                    '*2,000 members surveyed (2021)',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontStyle: FontStyle.italic,
                      color: FloColors.textMuted,
                      height: 1.48,
                    ),
                  ),
                ),

                const Spacer(flex: 3),

                // Powered by Flo Intelligence footer
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: Color(0xFF7B4EC9),
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Powered by ',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: FloColors.textBody,
                          ),
                        ),
                        Text(
                          'Flo Intelligence',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF7B4EC9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnalyzingOrbitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w * 0.5, h * 0.5);

    // Subtle soft glow circle behind battery
    canvas.drawCircle(
      center,
      w * 0.30,
      Paint()..color = const Color(0xFFF6F2FA),
    );

    // Tilted purple/pink orbital rings
    canvas.save();
    canvas.translate(center.dx, center.dy + 6);
    canvas.rotate(-0.18);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: w * 0.88, height: h * 0.34),
      Paint()
        ..color = const Color(0xFFD8B8F2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );
    canvas.rotate(0.32);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: w * 0.78, height: h * 0.28),
      Paint()
        ..color = const Color(0xFFF5B2C8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    canvas.restore();

    // Gray sleeping battery body
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: 66, height: 88),
      const Radius.circular(12),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(center.dx, center.dy - 48),
          width: 28,
          height: 12,
        ),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFFC8C8CE),
    );
    canvas.drawRRect(
      bodyRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFD8D8DE), Color(0xFFAEAEB6)],
        ).createShader(bodyRect.outerRect),
    );

    // Calm closed eyes & gentle smile
    final ink = Paint()
      ..color = const Color(0xFF333338)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(center.dx - 13, center.dy - 8),
        width: 12,
        height: 8,
      ),
      0.1,
      math.pi - 0.2,
      false,
      ink,
    );
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(center.dx + 13, center.dy - 8),
        width: 12,
        height: 8,
      ),
      0.1,
      math.pi - 0.2,
      false,
      ink,
    );
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy + 6),
        width: 14,
        height: 8,
      ),
      0.2,
      math.pi - 0.4,
      false,
      ink,
    );

    // Tiny pink pill blister accent on bottom-left
    canvas.save();
    canvas.translate(center.dx - 38, center.dy + 34);
    canvas.rotate(-0.3);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: 52, height: 24),
        const Radius.circular(4),
      ),
      Paint()..color = FloColors.primaryPink,
    );
    for (var i = -1; i <= 1; i++) {
      canvas.drawCircle(
        Offset(i * 12.0, 0),
        3.5,
        Paint()..color = Colors.white,
      );
    }
    canvas.restore();

    // Small purple & pink sparkles
    canvas.drawCircle(
      Offset(w * 0.80, h * 0.40),
      8,
      Paint()..color = const Color(0xFFB586E6),
    );
    canvas.drawCircle(
      Offset(w * 0.17, h * 0.34),
      5,
      Paint()..color = const Color(0xFFEFA1BB),
    );
  }

  @override
  bool shouldRepaint(covariant _AnalyzingOrbitPainter oldDelegate) => false;
}
