import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_mascot.dart';

/// Matches Batch 4 Image 1, Screen 3:
/// Deep purple night sky with "Finally, let's take a look at your sleep",
/// curved lavender S-path, Flori with starry purple sleep cap, and green
/// sleep-tracking card on the right.
class SleepIntroScreen extends StatelessWidget {
  const SleepIntroScreen({
    super.key,
    required this.onNext,
  });

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: const Color(0xFF2E1454),
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                  decoration: BoxDecoration(
                    color: FloColors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Finally, let's take a look at your sleep",
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: FloColors.primaryPink,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Tell us about your sleep to get tips to\n'
                        'improve it based on your cycle',
                        style: TextStyle(
                          fontSize: 17.5,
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

              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final w = constraints.maxWidth;
                    final h = constraints.maxHeight;
                    return Stack(
                      children: [
                        CustomPaint(
                          size: Size(w, h),
                          painter: _SleepPathPainter(),
                        ),
                        // Sparkles
                        Positioned(
                          left: w * 0.24,
                          top: h * 0.26,
                          child: const Icon(
                            Icons.auto_awesome_rounded,
                            color: Color(0xFF9F6FE8),
                            size: 32,
                          ),
                        ),
                        Positioned(
                          right: w * 0.22,
                          bottom: h * 0.22,
                          child: const Icon(
                            Icons.auto_awesome_rounded,
                            color: Color(0xFFB58AF0),
                            size: 34,
                          ),
                        ),
                        // Right green mini sleep widget + pink checkmark disc
                        Positioned(
                          right: w * 0.14,
                          top: h * 0.08,
                          child: Column(
                            children: [
                              Transform.rotate(
                                angle: -0.14,
                                child: Container(
                                  width: 78,
                                  height: 92,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF56C153),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 3,
                                    ),
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.bedtime_rounded,
                                      size: 34,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: FloColors.primaryPink,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2.5,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.check_rounded,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Left Flori with purple starry sleep cap
                        Positioned(
                          left: w * 0.06,
                          top: h * 0.34,
                          child: const Column(
                            children: [
                              FloriSleepyMascot(height: 152),
                              _SleepDisc(),
                            ],
                          ),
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
    );
  }
}

/// Flori wearing a cute starry purple nightcap for the sleep screens.
class FloriSleepyMascot extends StatelessWidget {
  const FloriSleepyMascot({
    super.key,
    this.height = 140,
  });

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: height * 1.05,
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: 0,
            child: FloriMascot(
              pose: FloriPose.waving,
              height: height * 0.90,
              showFeather: false,
            ),
          ),
          // Purple starry sleep cap resting on top of Flori
          Positioned(
            top: height * 0.04,
            child: Transform.rotate(
              angle: -0.18,
              child: Container(
                width: height * 0.48,
                height: height * 0.24,
                decoration: const BoxDecoration(
                  color: Color(0xFF9F6FE8),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(36),
                    bottom: Radius.circular(10),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.star_rounded, size: 10, color: Color(0xFFEBD9FF)),
                    Icon(Icons.star_rounded, size: 8, color: Color(0xFFEBD9FF)),
                    Icon(Icons.star_rounded, size: 10, color: Color(0xFFEBD9FF)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SleepDisc extends StatelessWidget {
  const _SleepDisc();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 16,
      decoration: BoxDecoration(
        color: const Color(0xFFF387AA),
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}

class _SleepPathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * 0.28, 0)
      ..cubicTo(
        w * 0.30,
        h * 0.20,
        w * 0.72,
        h * 0.16,
        w * 0.72,
        h * 0.36,
      )
      ..cubicTo(
        w * 0.72,
        h * 0.56,
        w * 0.28,
        h * 0.50,
        w * 0.28,
        h * 0.68,
      )
      ..cubicTo(
        w * 0.28,
        h * 0.84,
        w * 0.64,
        h * 0.80,
        w * 0.68,
        h * 0.96,
      );

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFF8348C9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _SleepPathPainter oldDelegate) => false;
}
