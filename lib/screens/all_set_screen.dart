import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 5 Image 3, Screen 2:
/// "You're all set, <Name>" with celebratory ring, raised phone, confetti,
/// and peach-pink-purple gradient "Okay, let's go!" button.
class AllSetScreen extends StatelessWidget {
  const AllSetScreen({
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
        body: FloriSkyBackground(
          showSkyline: false,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  SizedBox(
                    width: 280,
                    height: 310,
                    child: CustomPaint(painter: _AllSetPainter()),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "You're all set,\n$displayName",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: FloColors.textPrimary,
                      letterSpacing: -0.6,
                      height: 1.2,
                    ),
                  ),
                  const Spacer(flex: 2),
                  FloGradientButton(
                    label: "Okay, let's go!",
                    onPressed: onNext,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AllSetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final c = Offset(w * 0.5, h * 0.58);

    // Circular teal-gray-pink arc ring
    final ringRect = Rect.fromCircle(center: c, radius: 88);
    canvas.drawArc(
      ringRect,
      math.pi * 0.35,
      math.pi * 0.9,
      false,
      Paint()
        ..color = const Color(0xFF1F9287)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawArc(
      ringRect,
      -math.pi * 0.65,
      math.pi * 0.65,
      false,
      Paint()
        ..color = const Color(0xFF9E9EA6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawArc(
      ringRect,
      0.08,
      math.pi * 0.25,
      false,
      Paint()
        ..color = const Color(0xFFE03F6E)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeCap = StrokeCap.round,
    );

    // Cheerful woman silhouette inside ring
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.50),
      26,
      Paint()..color = const Color(0xFF4A2521),
    );
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.52),
      19,
      Paint()..color = const Color(0xFFE6BCA6),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.39, h * 0.58, 60, 74),
        const Radius.circular(24),
      ),
      Paint()..color = const Color(0xFF9EC7F0),
    );

    // Raised white arm holding pink gradient phone
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.42, h * 0.20, 22, 108),
        const Radius.circular(11),
      ),
      Paint()..color = FloColors.white,
    );
    canvas.save();
    canvas.translate(w * 0.49, h * 0.16);
    canvas.rotate(-0.24);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: 42, height: 28),
        const Radius.circular(6),
      ),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFF38A6F), Color(0xFF9C35C6)],
        ).createShader(const Rect.fromLTWH(-21, -14, 42, 28)),
    );
    canvas.restore();

    // Confetti streaks
    final rays = [
      (Offset(w * 0.16, h * 0.16), Offset(w * 0.24, h * 0.30), const Color(0xFFF5B727)),
      (Offset(w * 0.80, h * 0.14), Offset(w * 0.72, h * 0.30), const Color(0xFF8C55D6)),
      (Offset(w * 0.10, h * 0.44), Offset(w * 0.22, h * 0.48), const Color(0xFFED4A8B)),
      (Offset(w * 0.88, h * 0.42), Offset(w * 0.76, h * 0.48), const Color(0xFFDF8528)),
    ];
    for (final r in rays) {
      canvas.drawLine(
        r.$1,
        r.$2,
        Paint()
          ..color = r.$3
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AllSetPainter oldDelegate) => false;
}
