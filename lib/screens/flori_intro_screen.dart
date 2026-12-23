import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_mascot.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Image A, Screens 1, 2, and 3:
/// Flori the Well-Being Battery introducing herself across 3 steps:
/// 0: "You're in the right place! I'm Flori, your very own Well-Being Battery!"
/// 1: "I'll reflect how you feel and give you tips and insights to feel your best." (+ Experts badge)
/// 2: "Ready to start prioritizing your health with Flo?" (+ sparkles + "I'm ready")
class FloriIntroScreen extends StatelessWidget {
  const FloriIntroScreen({
    super.key,
    required this.stepIndex,
    required this.onNext,
  }) : assert(stepIndex >= 0 && stepIndex <= 2);

  final int stepIndex;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final String message = switch (stepIndex) {
      0 => "You're in the right place!\nI'm Flori, your very own\nWell-Being Battery!",
      1 => "I'll reflect how you feel and\ngive you tips and insights\nto feel your best.",
      _ => 'Ready to start prioritizing\nyour health with Flo?',
    };

    final FloriPose pose = switch (stepIndex) {
      0 => FloriPose.curious,
      1 => FloriPose.waving,
      _ => FloriPose.cheering,
    };

    final String buttonLabel = stepIndex == 2 ? "I'm ready" : 'Next';

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: FloriSkyBackground(
          child: SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 5),

                // White speech bubble with pointer + optional teal Experts badge
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 22,
                            ),
                            decoration: BoxDecoration(
                              color: FloColors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 14,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Text(
                              message,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w700,
                                color: FloColors.textPrimary,
                                height: 1.32,
                                letterSpacing: -0.25,
                              ),
                            ),
                          ),
                          // Bubble pointer triangle
                          SizedBox(
                            height: 16,
                            width: 30,
                            child: CustomPaint(
                              painter: _BubbleTailPainter(),
                            ),
                          ),
                        ],
                      ),
                      if (stepIndex == 1)
                        const Positioned(
                          right: -12,
                          bottom: -24,
                          child: DevelopedWithExpertsBadge(size: 82),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 6),

                // Flori mascot
                FloriMascot(
                  pose: pose,
                  height: 220,
                  showFeather: stepIndex != 2,
                ),

                const Spacer(flex: 3),

                // Bottom centered CTA pill button
                Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: FloPrimaryButton(
                    label: buttonLabel,
                    enabled: true,
                    width: 158,
                    height: 50,
                    onPressed: onNext,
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

class _BubbleTailPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width * 0.5, size.height)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = FloColors.white);
  }

  @override
  bool shouldRepaint(covariant _BubbleTailPainter oldDelegate) => false;
}
