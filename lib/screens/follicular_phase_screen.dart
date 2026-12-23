import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_mascot.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 3 Image 3, Screen 4:
/// "<Name>, it's likely you're in your follicular phase" with Flori wearing
/// sunglasses above the Estrogen & Progesterone hormone curve chart.
class FollicularPhaseScreen extends StatelessWidget {
  const FollicularPhaseScreen({
    super.key,
    required this.userName,
    required this.onNext,
  });

  final String userName;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final displayName = userName.trim().isEmpty ? 'friend' : userName.trim();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: Column(
          children: [
            // Top soft lavender-pink hormone curve illustration
            Expanded(
              flex: 56,
              child: FloriSkyBackground(
                showSkyline: false,
                child: SafeArea(
                  bottom: false,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        children: [
                          // Smooth hormone chart painter
                          CustomPaint(
                            size: Size(
                              constraints.maxWidth,
                              constraints.maxHeight,
                            ),
                            painter: _HormoneChartPainter(),
                          ),
                          // Flori with cool sunglasses
                          Positioned(
                            left: constraints.maxWidth * 0.25,
                            top: constraints.maxHeight * 0.04,
                            child: const _FloriWithSunglasses(),
                          ),
                          // "Cycle / Follicular" callout badge
                          Positioned(
                            left: 16,
                            top: constraints.maxHeight * 0.14,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: FloColors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Cycle',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      color: FloColors.textMuted,
                                    ),
                                  ),
                                  Text(
                                    'Follicular',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: FloColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Hormone labels
                          Positioned(
                            left: 18,
                            top: constraints.maxHeight * 0.48,
                            child: const Text(
                              'Estrogen',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF28969E),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 16,
                            top: constraints.maxHeight * 0.40,
                            child: const Text(
                              'Progesterone',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFDF8528),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),

            // Bottom copy + Next pill button
            Expanded(
              flex: 44,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(26, 28, 26, 26),
                  child: Column(
                    children: [
                      Text.rich(
                        TextSpan(
                          style: const TextStyle(
                            fontSize: 22.5,
                            fontWeight: FontWeight.w800,
                            color: FloColors.textPrimary,
                            letterSpacing: -0.45,
                            height: 1.25,
                          ),
                          children: [
                            TextSpan(text: "$displayName, it's likely you're in your\n"),
                            const TextSpan(
                              text: 'follicular',
                              style: TextStyle(color: FloColors.primaryPink),
                            ),
                            const TextSpan(text: ' phase'),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'This is the first phase of your cycle, starting with\n'
                        'your period and ending in ovulation.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.8,
                          color: FloColors.textMuted,
                          height: 1.42,
                        ),
                      ),
                      const Spacer(),
                      FloPrimaryButton(
                        label: 'Next',
                        enabled: true,
                        onPressed: onNext,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FloriWithSunglasses extends StatelessWidget {
  const _FloriWithSunglasses();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        const FloriMascot(
          pose: FloriPose.waving,
          height: 130,
          showFeather: false,
        ),
        // Playful dark sunglasses accent tilted over Flori's top-left corner
        Positioned(
          top: 32,
          left: 26,
          child: Transform.rotate(
            angle: -0.42,
            child: Container(
              width: 34,
              height: 14,
              decoration: BoxDecoration(
                color: const Color(0xFF222225),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HormoneChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final baseY = h * 0.78;

    // Estrogen (teal) curve
    final estrogen = Path()
      ..moveTo(0, baseY - 12)
      ..cubicTo(
        w * 0.16,
        baseY - 18,
        w * 0.25,
        h * 0.44,
        w * 0.36,
        h * 0.44,
      )
      ..cubicTo(
        w * 0.48,
        h * 0.44,
        w * 0.56,
        baseY - 24,
        w * 0.72,
        h * 0.56,
      )
      ..cubicTo(
        w * 0.86,
        h * 0.46,
        w * 0.94,
        baseY - 14,
        w,
        baseY - 6,
      );
    canvas.drawPath(
      estrogen,
      Paint()
        ..color = const Color(0xFF28969E)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    );

    // Progesterone (orange) curve
    final progesterone = Path()
      ..moveTo(0, baseY - 4)
      ..lineTo(w * 0.34, baseY - 4)
      ..cubicTo(
        w * 0.48,
        baseY - 8,
        w * 0.62,
        h * 0.42,
        w * 0.78,
        h * 0.44,
      )
      ..cubicTo(
        w * 0.88,
        h * 0.46,
        w * 0.94,
        baseY - 16,
        w,
        baseY - 8,
      );
    canvas.drawPath(
      progesterone,
      Paint()
        ..color = const Color(0xFFDF8528)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    );

    // Vertical pink dashed indicator line
    final dashX = w * 0.24;
    for (var y = h * 0.28; y < baseY - 6; y += 9) {
      canvas.drawLine(
        Offset(dashX, y),
        Offset(dashX, y + 4),
        Paint()
          ..color = FloColors.primaryPink
          ..strokeWidth = 2.0,
      );
    }
    // Small pink triangle marker at base
    final tri = Path()
      ..moveTo(dashX - 6, baseY - 10)
      ..lineTo(dashX + 6, baseY - 10)
      ..lineTo(dashX, baseY - 1)
      ..close();
    canvas.drawPath(tri, Paint()..color = FloColors.primaryPink);

    // Horizontal phase timeline bar
    final barPaint = Paint()..strokeCap = StrokeCap.round;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.04, baseY, w * 0.20, 8),
        const Radius.circular(4),
      ),
      barPaint..color = const Color(0xFFF38DAE),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.26, baseY, w * 0.24, 8),
        const Radius.circular(4),
      ),
      barPaint..color = const Color(0xFF66B9BF),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.52, baseY, w * 0.44, 8),
        const Radius.circular(4),
      ),
      barPaint..color = const Color(0xFF8C8C92),
    );

    // Phase bar captions
    _drawLabel(canvas, 'Period', Offset(w * 0.08, baseY + 14), FloColors.primaryPink);
    _drawLabel(canvas, 'Fertile days', Offset(w * 0.29, baseY + 14), const Color(0xFF28969E));
    _drawLabel(canvas, 'Follicular', Offset(w * 0.19, baseY + 34), FloColors.textMuted);
    _drawLabel(canvas, 'Luteal', Offset(w * 0.68, baseY + 34), FloColors.textMuted);
  }

  void _drawLabel(Canvas canvas, String text, Offset pos, Color color) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, pos);
  }

  @override
  bool shouldRepaint(covariant _HormoneChartPainter oldDelegate) => false;
}
