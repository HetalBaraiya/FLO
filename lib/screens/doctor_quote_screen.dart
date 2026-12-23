import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Image C, Screen 2:
/// Doctor testimonial quote bubble ("I always recommend Flo to my patients...")
/// above a blush background with doctor illustration, Dr. Renita White info card,
/// and bottom centered pink pill "Next" button.
class DoctorQuoteScreen extends StatelessWidget {
  const DoctorQuoteScreen({
    super.key,
    required this.onNext,
    this.onBack,
  });

  final VoidCallback onNext;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.blushBackground,
        body: Stack(
          children: [
            // Top white speech bubble with bottom-right downward pointer
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    color: FloColors.white,
                    padding: EdgeInsets.fromLTRB(
                      20,
                      MediaQuery.of(context).padding.top + 8,
                      24,
                      26,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (onBack != null)
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: onBack,
                            icon: const Icon(
                              Icons.chevron_left_rounded,
                              size: 30,
                              color: FloColors.textPrimary,
                            ),
                          ),
                        const SizedBox(height: 10),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6),
                          child: Text.rich(
                            TextSpan(
                              style: TextStyle(
                                fontSize: 22.5,
                                fontWeight: FontWeight.w800,
                                height: 1.25,
                                letterSpacing: -0.45,
                                color: FloColors.textPrimary,
                              ),
                              children: [
                                TextSpan(
                                  text: '“I always recommend Flo to my '
                                      'patients. ',
                                  style: TextStyle(color: FloColors.primaryPink),
                                ),
                                TextSpan(
                                  text: 'The predictions are very reliable, '
                                      'and this helps them plan their lives '
                                      'better.”',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Speech bubble downward triangle tail on right
                  SizedBox(
                    height: 28,
                    width: double.infinity,
                    child: CustomPaint(
                      painter: _SpeechTailPainter(),
                    ),
                  ),
                ],
              ),
            ),

            // Doctor stylized vector portrait on bottom-left (swap with Image.asset if desired)
            const Positioned(
              left: -18,
              bottom: 0,
              child: _DoctorPortraitIllustration(
                width: 240,
                height: 410,
              ),
            ),

            // Right-aligned doctor credentials white card
            Positioned(
              right: 14,
              top: MediaQuery.of(context).size.height * 0.44,
              child: Container(
                width: 196,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
                decoration: BoxDecoration(
                  color: FloColors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Dr. Renita White',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF4C4C52),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Georgia, US',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: FloColors.textMuted,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Obstetrician and\ngynecologist,',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: FloColors.textMuted,
                        height: 1.32,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Flo medical board member',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: FloColors.primaryPink,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom centered Next pill button
            Positioned(
              left: 0,
              right: 0,
              bottom: MediaQuery.of(context).padding.bottom + 24,
              child: Center(
                child: FloPrimaryButton(
                  label: 'Next',
                  enabled: true,
                  onPressed: onNext,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpeechTailPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.62, 0)
      ..lineTo(w * 0.72, h)
      ..lineTo(w * 0.82, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = FloColors.white);
  }

  @override
  bool shouldRepaint(covariant _SpeechTailPainter oldDelegate) => false;
}

/// Clean stylized vector portrait placeholder for Dr. Renita White.
/// Replace with `Image.asset('assets/dr_renita_white.png')` if you add a photo.
class _DoctorPortraitIllustration extends StatelessWidget {
  const _DoctorPortraitIllustration({
    required this.width,
    required this.height,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _DoctorPortraitPainter(),
      ),
    );
  }
}

class _DoctorPortraitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Hair silhouette (curly dark afro-textured profile)
    final hairPaint = Paint()..color = const Color(0xFF1F1B20);
    canvas.drawCircle(Offset(w * 0.42, h * 0.24), w * 0.20, hairPaint);
    canvas.drawCircle(Offset(w * 0.30, h * 0.19), w * 0.12, hairPaint);
    canvas.drawCircle(Offset(w * 0.42, h * 0.14), w * 0.12, hairPaint);
    canvas.drawCircle(Offset(w * 0.27, h * 0.30), w * 0.11, hairPaint);
    canvas.drawCircle(Offset(w * 0.52, h * 0.19), w * 0.11, hairPaint);

    // Warm skin tone
    final skin = Paint()..color = const Color(0xFF8C563C);
    // Neck
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.42, h * 0.34, w * 0.14, h * 0.14),
        const Radius.circular(14),
      ),
      skin,
    );
    // Face
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.48, h * 0.27),
        width: w * 0.32,
        height: h * 0.21,
      ),
      skin,
    );

    // Warm bright smile
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.51, h * 0.305),
        width: w * 0.14,
        height: h * 0.055,
      ),
      0.1,
      2.94,
      true,
      Paint()..color = Colors.white,
    );

    // Eyes
    final eye = Paint()..color = const Color(0xFF1E191B);
    canvas.drawCircle(Offset(w * 0.44, h * 0.255), 3.6, eye);
    canvas.drawCircle(Offset(w * 0.56, h * 0.255), 3.6, eye);

    // Burgundy blouse
    final blouse = Path()
      ..moveTo(w * 0.20, h)
      ..lineTo(w * 0.28, h * 0.44)
      ..lineTo(w * 0.72, h * 0.44)
      ..lineTo(w * 0.80, h)
      ..close();
    canvas.drawPath(blouse, Paint()..color = const Color(0xFF6A1B32));

    // White lab coat left and right lapels
    final coat = Paint()..color = FloColors.white;
    final leftCoat = Path()
      ..moveTo(w * 0.04, h)
      ..lineTo(w * 0.14, h * 0.47)
      ..quadraticBezierTo(w * 0.28, h * 0.41, w * 0.40, h * 0.42)
      ..lineTo(w * 0.38, h)
      ..close();
    final rightCoat = Path()
      ..moveTo(w * 0.62, h)
      ..lineTo(w * 0.60, h * 0.42)
      ..quadraticBezierTo(w * 0.74, h * 0.42, w * 0.86, h * 0.50)
      ..lineTo(w * 0.94, h)
      ..close();
    canvas.drawPath(leftCoat, coat);
    canvas.drawPath(rightCoat, coat);

    // Stethoscope subtle strap
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.38, h * 0.42)
        ..quadraticBezierTo(w * 0.34, h * 0.58, w * 0.36, h * 0.74),
      Paint()
        ..color = const Color(0xFF2D2D32)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _DoctorPortraitPainter oldDelegate) => false;
}
