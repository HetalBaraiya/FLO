import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 4 Image 3, Screen 2:
/// "The world's #1 women's health app" with lavender #1 trophy, pink Flo
/// rosette badge, and animated circular progress ring ("18%" -> "100%").
class WorldsNumberOneScreen extends StatefulWidget {
  const WorldsNumberOneScreen({
    super.key,
    required this.onComplete,
    this.autoAdvance = true,
  });

  final VoidCallback onComplete;
  final bool autoAdvance;

  @override
  State<WorldsNumberOneScreen> createState() => _WorldsNumberOneScreenState();
}

class _WorldsNumberOneScreenState extends State<WorldsNumberOneScreen> {
  int _percent = 18;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.autoAdvance) {
      _timer = Timer.periodic(const Duration(milliseconds: 55), (t) {
        if (!mounted) {
          t.cancel();
          return;
        }
        setState(() {
          _percent = (_percent + 2).clamp(0, 100);
        });
        if (_percent >= 100) {
          t.cancel();
          Future.delayed(const Duration(milliseconds: 260), () {
            if (mounted) widget.onComplete();
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onComplete,
        child: Scaffold(
          backgroundColor: FloColors.white,
          body: Column(
            children: [
              // Top blush-lavender trophy illustration
              Expanded(
                flex: 52,
                child: FloriSkyBackground(
                  showSkyline: false,
                  child: SafeArea(
                    bottom: false,
                    child: Center(
                      child: SizedBox(
                        width: 240,
                        height: 260,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CustomPaint(
                              size: const Size(240, 260),
                              painter: _TrophyPainter(),
                            ),
                            const Positioned(
                              top: 72,
                              child: Text(
                                '#1',
                                style: TextStyle(
                                  fontSize: 64,
                                  fontWeight: FontWeight.w900,
                                  color: FloColors.white,
                                  letterSpacing: -2,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 14,
                              left: 42,
                              child: Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: FloColors.primaryPink,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2.5,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: const FloFeatherMark(
                                  size: 28,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Bottom title & progress circle
              Expanded(
                flex: 48,
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            color: FloColors.textPrimary,
                            letterSpacing: -0.5,
                            height: 1.24,
                          ),
                          children: [
                            TextSpan(text: 'The '),
                            TextSpan(
                              text: "world's #1\n",
                              style: TextStyle(color: FloColors.primaryPink),
                            ),
                            TextSpan(text: "women's health app"),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 44),
                      SizedBox(
                        width: 112,
                        height: 112,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CustomPaint(
                              size: const Size(112, 112),
                              painter: _ProgressRingPainter(_percent / 100),
                            ),
                            Text(
                              '$_percent%',
                              style: const TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.w800,
                                color: FloColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Personalizing your experience ...',
                        style: TextStyle(
                          fontSize: 14,
                          color: FloColors.textBody,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrophyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final cupPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFC29EF2), Color(0xFF9F6FE8)],
      ).createShader(Rect.fromLTWH(w * 0.22, h * 0.14, w * 0.56, h * 0.62));

    // Left & right handles
    final handleStroke = Paint()
      ..color = const Color(0xFFB386F0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromLTWH(w * 0.06, h * 0.22, w * 0.30, h * 0.34),
      math.pi * 0.5,
      math.pi,
      false,
      handleStroke,
    );
    canvas.drawArc(
      Rect.fromLTWH(w * 0.64, h * 0.22, w * 0.30, h * 0.34),
      -math.pi * 0.5,
      math.pi,
      false,
      handleStroke,
    );

    // Trophy cup body
    final cup = Path()
      ..moveTo(w * 0.20, h * 0.16)
      ..lineTo(w * 0.80, h * 0.16)
      ..quadraticBezierTo(w * 0.78, h * 0.64, w * 0.50, h * 0.66)
      ..quadraticBezierTo(w * 0.22, h * 0.64, w * 0.20, h * 0.16)
      ..close();
    canvas.drawPath(cup, cupPaint);

    // Stem & base
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.74),
        width: 24,
        height: 44,
      ),
      Paint()..color = const Color(0xFFB289ED),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(w * 0.50, h * 0.86),
          width: 112,
          height: 22,
        ),
        const Radius.circular(8),
      ),
      Paint()..color = const Color(0xFF9F6FE8),
    );

    // Hands holding sides of the trophy
    final skin = Paint()..color = const Color(0xFFE7B8A2);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.36, 20, h * 0.62),
        const Radius.circular(10),
      ),
      skin,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.77, h * 0.36, 20, h * 0.62),
        const Radius.circular(10),
      ),
      skin,
    );
  }

  @override
  bool shouldRepaint(covariant _TrophyPainter oldDelegate) => false;
}

class _ProgressRingPainter extends CustomPainter {
  const _ProgressRingPainter(this.progress);

  final double progress;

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
        ..color = const Color(0xFFDFDFE4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6,
    );
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * progress,
      false,
      Paint()
        ..color = FloColors.primaryPink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
