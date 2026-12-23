import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import 'sleep_intro_screen.dart';

/// Matches Batch 4 Image 3, Screen 1:
/// Deep purple sleep score gauge ("Good / Sleep score") with winking sleepy
/// Flori, floating "Time asleep" & "Recommended" mini cards, and bottom copy.
class SleepScoreScreen extends StatelessWidget {
  const SleepScoreScreen({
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
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: Column(
          children: [
            // Deep royal purple showcase panel
            Expanded(
              flex: 52,
              child: Container(
                width: double.infinity,
                color: const Color(0xFF2E1454),
                child: SafeArea(
                  bottom: false,
                  child: Stack(
                    children: [
                      // Floating "Time asleep" pill
                      Positioned(
                        right: 92,
                        top: 26,
                        child: Transform.rotate(
                          angle: -0.1,
                          child: const _TinyTagCard(
                            icon: Icons.bedtime_rounded,
                            iconColor: Color(0xFF8355D6),
                            label: 'Time asleep',
                          ),
                        ),
                      ),
                      // Floating "Recommended" pill
                      Positioned(
                        right: 16,
                        top: 96,
                        child: Transform.rotate(
                          angle: 0.08,
                          child: const _TinyTagCard(
                            icon: Icons.emoji_events_rounded,
                            iconColor: Color(0xFFDF8528),
                            label: 'Recommended',
                          ),
                        ),
                      ),
                      // Circular Sleep Score ring gauge
                      Positioned(
                        left: 22,
                        bottom: 42,
                        child: SizedBox(
                          width: 210,
                          height: 210,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomPaint(
                                size: const Size(210, 210),
                                painter: _ScoreArcPainter(),
                              ),
                              const Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.bedtime_rounded,
                                    color: Color(0xFF9E7EE6),
                                    size: 28,
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Good',
                                    style: TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                      letterSpacing: -0.6,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Sleep score',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      color: Color(0xFFD5CBE4),
                                    ),
                                  ),
                                ],
                              ),
                              Positioned(
                                left: 10,
                                top: 52,
                                child: Container(
                                  width: 28,
                                  height: 28,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF4CAF50),
                                  ),
                                  child: const Icon(
                                    Icons.check_rounded,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Sleepy Flori standing at bottom-right
                      const Positioned(
                        right: 12,
                        bottom: 8,
                        child: FloriSleepyMascot(height: 166),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom white copy & CTA
            Expanded(
              flex: 48,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 22, 28, 22),
                  child: Column(
                    children: [
                      Text(
                        "$displayName, you're on the right track\nwith your sleep",
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 21.5,
                          fontWeight: FontWeight.w800,
                          color: FloColors.textPrimary,
                          letterSpacing: -0.4,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Getting at least 7 hours of sleep helps keep\n'
                        'hormones balanced, especially those that affect\n'
                        'mood, fertility, and menstrual cycles.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.8,
                          color: FloColors.textMuted,
                          height: 1.44,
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

class _TinyTagCard extends StatelessWidget {
  const _TinyTagCard({
    required this.icon,
    required this.iconColor,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
      decoration: BoxDecoration(
        color: FloColors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: iconColor),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              color: FloColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;
    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..color = Colors.white.withOpacity(0.16)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10,
    );
    canvas.drawArc(
      rect,
      -math.pi * 0.9,
      math.pi * 1.45,
      false,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ScoreArcPainter oldDelegate) => false;
}
