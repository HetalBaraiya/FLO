import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_mascot.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 3 Image 1, Screen 3:
/// "First, let's look at your cycle / Find out your Well-Being Battery charge today"
/// with curved pink S-path connecting Flori and two locked milestone platforms.
class WellBeingJourneyScreen extends StatelessWidget {
  const WellBeingJourneyScreen({
    super.key,
    required this.onNext,
  });

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: FloriSkyBackground(
          showSkyline: false,
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 22),
                // Top white rounded callout card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                    decoration: BoxDecoration(
                      color: FloColors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "First, let's look at your cycle",
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: FloColors.primaryPink,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Find out your Well-Being Battery\ncharge today',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: FloColors.textPrimary,
                            height: 1.25,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Curved S-path journey illustration
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final w = constraints.maxWidth;
                      final h = constraints.maxHeight;
                      return Stack(
                        children: [
                          CustomPaint(
                            size: Size(w, h),
                            painter: _JourneyPathPainter(),
                          ),
                          // Top active platform with Flori
                          Positioned(
                            right: w * 0.14,
                            top: h * 0.08,
                            child: const Column(
                              children: [
                                FloriMascot(
                                  pose: FloriPose.curious,
                                  height: 124,
                                  showFeather: false,
                                ),
                                _JourneyDisc(active: true),
                              ],
                            ),
                          ),
                          // Middle locked platform
                          Positioned(
                            left: w * 0.16,
                            top: h * 0.41,
                            child: const _LockedPlatform(),
                          ),
                          // Bottom locked platform
                          Positioned(
                            right: w * 0.18,
                            bottom: h * 0.11,
                            child: const _LockedPlatform(),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(bottom: 26),
                  child: FloPrimaryButton(
                    label: 'Next',
                    enabled: true,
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

class _JourneyPathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * 0.72, h * 0.34)
      ..cubicTo(
        w * 0.70,
        h * 0.44,
        w * 0.28,
        h * 0.38,
        w * 0.28,
        h * 0.56,
      )
      ..cubicTo(
        w * 0.28,
        h * 0.72,
        w * 0.68,
        h * 0.68,
        w * 0.70,
        h * 0.84,
      );

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFF699B8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _JourneyPathPainter oldDelegate) => false;
}

class _JourneyDisc extends StatelessWidget {
  const _JourneyDisc({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 68,
      height: 18,
      decoration: BoxDecoration(
        color: active ? FloColors.primaryPink : const Color(0xFFC4C4C8),
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: (active ? FloColors.primaryPink : Colors.black)
                .withOpacity(0.18),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
    );
  }
}

class _LockedPlatform extends StatelessWidget {
  const _LockedPlatform();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.42),
            borderRadius: BorderRadius.circular(18),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.lock_rounded,
            size: 38,
            color: Color(0xFF939398),
          ),
        ),
        const SizedBox(height: 4),
        const _JourneyDisc(active: false),
      ],
    );
  }
}
