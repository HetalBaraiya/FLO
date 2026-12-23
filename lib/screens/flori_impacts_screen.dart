import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_mascot.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 3 Image 2, Screen 2:
/// "I'll reflect your sleep, activity, and cycle to see what impacts your well-being."
/// with Flori surrounded by 4 floating mini metric cards (Cycle, Sleep, Symptoms, Activity).
class FloriImpactsScreen extends StatelessWidget {
  const FloriImpactsScreen({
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
        body: FloriSkyBackground(
          child: SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8, top: 6),
                    child: IconButton(
                      onPressed: onBack,
                      icon: const Icon(
                        Icons.chevron_left_rounded,
                        size: 30,
                        color: FloColors.textPrimary,
                      ),
                    ),
                  ),
                ),
                const Spacer(flex: 2),

                // White speech bubble with pointer
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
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
                        child: const Text(
                          "I'll reflect your sleep,\nactivity, and cycle to see\nwhat impacts your well-\nbeing.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: FloColors.textPrimary,
                            height: 1.32,
                            letterSpacing: -0.25,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 16,
                        width: 28,
                        child: CustomPaint(painter: _TailPainter()),
                      ),
                    ],
                  ),
                ),

                // Flori surrounded by 4 floating mini cards
                SizedBox(
                  height: 290,
                  width: double.infinity,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const FloriMascot(
                        pose: FloriPose.cheering,
                        height: 220,
                        showFeather: false,
                      ),
                      const Positioned(
                        left: 24,
                        top: 22,
                        child: _MiniMetricCard(
                          label: 'Cycle',
                          icon: Icons.autorenew_rounded,
                          iconColor: Color(0xFF9C72C9),
                          angle: -0.08,
                        ),
                      ),
                      const Positioned(
                        right: 24,
                        top: 22,
                        child: _MiniMetricCard(
                          label: 'Sleep',
                          icon: Icons.nights_stay_rounded,
                          iconColor: Color(0xFF6B65C7),
                          angle: 0.08,
                        ),
                      ),
                      const Positioned(
                        left: 28,
                        bottom: 34,
                        child: _MiniMetricCard(
                          label: 'Symptoms',
                          icon: Icons.search_rounded,
                          iconColor: FloColors.primaryPink,
                          angle: -0.06,
                        ),
                      ),
                      const Positioned(
                        right: 26,
                        bottom: 34,
                        child: _MiniMetricCard(
                          label: 'Activity',
                          icon: Icons.directions_run_rounded,
                          iconColor: Color(0xFF47B34B),
                          angle: 0.07,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 2),
                Padding(
                  padding: const EdgeInsets.only(bottom: 30),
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

class _MiniMetricCard extends StatelessWidget {
  const _MiniMetricCard({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.angle,
  });

  final String label;
  final IconData icon;
  final Color iconColor;
  final double angle;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      child: Container(
        width: 120,
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
        decoration: BoxDecoration(
          color: FloColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(icon, size: 15, color: iconColor),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: FloColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              height: 6,
              width: 72,
              decoration: BoxDecoration(
                color: const Color(0xFFECECEF),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 5),
            Container(
              height: 6,
              width: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F3F6),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TailPainter extends CustomPainter {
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
  bool shouldRepaint(covariant _TailPainter oldDelegate) => false;
}
