import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/flo_feather_logo.dart';

/// Matches Batch 5 Image 1, Screen 3:
/// Pink-to-purple gradient celebration with bunting flags, white Flo feather,
/// "Congratulations, you've got Flo Premium!" and solid black "Let's go" pill.
class PremiumCongratsScreen extends StatelessWidget {
  const PremiumCongratsScreen({
    super.key,
    required this.onNext,
  });

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFBC42BF),
                Color(0xFFE03F9A),
                Color(0xFFED4D93),
              ],
            ),
          ),
          child: SafeArea(
            child: Stack(
              children: [
                // Festive bunting flags across top
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SizedBox(
                    height: 92,
                    child: CustomPaint(painter: _BuntingPainter()),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),
                      const FloFeatherMark(size: 138, color: Colors.white),
                      const SizedBox(height: 12),
                      const FloWordmark(width: 96, color: Colors.white),
                      const SizedBox(height: 28),
                      const Text(
                        "Congratulations,\nyou've got Flo Premium!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.4,
                          height: 1.25,
                        ),
                      ),
                      const Spacer(flex: 4),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: onNext,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0A0A0C),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: const Text(
                            "Let's go",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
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

class _BuntingPainter extends CustomPainter {
  const _BuntingPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final colors = [
      const Color(0xFFED4D7A),
      const Color(0xFF7B9AF2),
      const Color(0xFFF6A56F),
      const Color(0xFF60C8B8),
    ];

    final stringPaint = Paint()
      ..color = const Color(0xFF2B2038)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final path = Path()
      ..moveTo(0, 12)
      ..quadraticBezierTo(w * 0.5, 62, w, 18);
    canvas.drawPath(path, stringPaint);

    for (var i = 0; i < 8; i++) {
      final t = (i + 0.5) / 8;
      final x = w * t;
      final y = 12 + (1 - (2 * t - 1) * (2 * t - 1)) * 28;
      final flag = Path()
        ..moveTo(x - 10, y)
        ..lineTo(x + 10, y + 2)
        ..lineTo(x + 8, y + 26)
        ..lineTo(x - 2, y + 20)
        ..lineTo(x - 12, y + 24)
        ..close();
      canvas.drawPath(flag, Paint()..color = colors[i % colors.length]);
    }
  }

  @override
  bool shouldRepaint(covariant _BuntingPainter oldDelegate) => false;
}
