import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 5 Image 2, Screen 3:
/// "Welcome to Flo for Partners" with high-five couple card, mini tab bar,
/// 3 pairing steps, and "Continue to my Flo" button.
class WelcomePartnersScreen extends StatelessWidget {
  const WelcomePartnersScreen({
    super.key,
    required this.onContinue,
  });

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: Column(
          children: [
            // Top blush preview card with high-five illustration + mini nav
            Expanded(
              flex: 52,
              child: FloriSkyBackground(
                showSkyline: false,
                child: SafeArea(
                  bottom: false,
                  child: Center(
                    child: Container(
                      width: 286,
                      padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
                      decoration: BoxDecoration(
                        color: FloColors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: 150,
                            child: CustomPaint(
                              size: const Size(240, 150),
                              painter: _HighFivePainter(),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFAFAFC),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.people_alt_rounded,
                                      size: 14,
                                      color: FloColors.textPrimary,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      'New feature',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Explore Flo for Partners >',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: FloColors.primaryPink,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Icon(Icons.calendar_today_rounded, size: 18),
                              Icon(Icons.grid_view_rounded,
                                  size: 18, color: FloColors.skipGray),
                              Icon(Icons.chat_bubble_outline_rounded,
                                  size: 18, color: FloColors.skipGray),
                              Icon(Icons.people_outline_rounded, size: 18),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Bottom title, checklist & CTA
            Expanded(
              flex: 48,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(26, 26, 26, 24),
                  child: Column(
                    children: [
                      const Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontSize: 22.5,
                            fontWeight: FontWeight.w800,
                            color: FloColors.textPrimary,
                            letterSpacing: -0.4,
                          ),
                          children: [
                            TextSpan(text: 'Welcome to '),
                            TextSpan(
                              text: 'Flo for Partners',
                              style: TextStyle(color: FloColors.primaryPink),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      const _StepRow('Your pairing code has been created.',
                          done: true),
                      const SizedBox(height: 14),
                      const _StepRow(
                          "He'll use the code to pair your profiles.",
                          done: false),
                      const SizedBox(height: 14),
                      const _StepRow(
                          'Then you can both use Flo for Partners.',
                          done: false),
                      const Spacer(),
                      FloPrimaryButton(
                        label: 'Continue to my Flo',
                        enabled: true,
                        width: 210,
                        height: 50,
                        onPressed: onContinue,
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

class _StepRow extends StatelessWidget {
  const _StepRow(this.text, {required this.done});

  final String text;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: done ? FloColors.primaryPink : const Color(0xFFB4B4BA),
          ),
          child: const Icon(
            Icons.check_rounded,
            size: 13,
            color: Colors.white,
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13.8,
              color: done ? FloColors.textBody : FloColors.textMuted,
              fontWeight: done ? FontWeight.w500 : FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _HighFivePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft cream shirt left person
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.42, 62, 84),
        const Radius.circular(18),
      ),
      Paint()..color = const Color(0xFFF3ECE4),
    );
    canvas.drawCircle(
      Offset(w * 0.27, h * 0.25),
      22,
      Paint()..color = const Color(0xFFE0B4A0),
    );

    // Lavender shirt right person
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.58, h * 0.42, 62, 84),
        const Radius.circular(18),
      ),
      Paint()..color = const Color(0xFFB8A2E8),
    );
    canvas.drawCircle(
      Offset(w * 0.71, h * 0.26),
      21,
      Paint()..color = const Color(0xFFD57B48),
    );

    // High-five raised hands meeting at center
    final arm = Paint()
      ..color = const Color(0xFFE0B4A0)
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.34, h * 0.48), Offset(w * 0.48, h * 0.22), arm);
    canvas.drawLine(
      Offset(w * 0.62, h * 0.48),
      Offset(w * 0.50, h * 0.22),
      Paint()
        ..color = const Color(0xFFE6BCA6)
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _HighFivePainter oldDelegate) => false;
}
