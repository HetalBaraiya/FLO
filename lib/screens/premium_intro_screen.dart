import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 5 Image 3, Screen 3:
/// "Exclusive to Premium" — "Know your body better" with floating mini preview
/// cards ("How you might feel tomorrow", "Symptom patterns", "Cycle trends").
class PremiumIntroScreen extends StatelessWidget {
  const PremiumIntroScreen({
    super.key,
    required this.onGetStarted,
  });

  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: FloriSkyBackground(
          showSkyline: false,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                children: [
                  const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FloWordmark(width: 44, color: FloColors.primaryPink),
                      SizedBox(width: 2),
                      FloFeatherMark(size: 24, color: FloColors.primaryPink),
                    ],
                  ),
                  const SizedBox(height: 22),

                  // Floating card collage
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                          top: 0,
                          child: Container(
                            width: 256,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: FloColors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 14,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: const Column(
                              children: [
                                Text(
                                  'How you might feel tomorrow',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    CircleAvatar(
                                      radius: 18,
                                      backgroundColor: Color(0xFFFDE6EB),
                                      child: Text('❤️'),
                                    ),
                                    CircleAvatar(
                                      radius: 18,
                                      backgroundColor: Color(0xFFFFF3DC),
                                      child: Text('😊'),
                                    ),
                                    CircleAvatar(
                                      radius: 18,
                                      backgroundColor: Color(0xFFF2E6F5),
                                      child: Text('⚡'),
                                    ),
                                    CircleAvatar(
                                      radius: 18,
                                      backgroundColor: Color(0xFFE6ECF7),
                                      child: Text('🌙'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 0,
                          top: 108,
                          child: _PreviewCard(
                            title: 'Symptom patterns',
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                5,
                                (i) => Container(
                                  width: 14,
                                  height: 14,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: i == 2
                                        ? const Color(0xFFA048C6)
                                        : const Color(0xFFF0D5E4),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          top: 146,
                          child: _PreviewCard(
                            title: 'Cycle trends',
                            child: SizedBox(
                              height: 70,
                              width: 132,
                              child: CustomPaint(painter: _TrendLinePainter()),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // "Exclusive to Premium" badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF2736F), Color(0xFF6B59C9)],
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Exclusive to Premium',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Know your body better',
                    style: TextStyle(
                      fontSize: 22.5,
                      fontWeight: FontWeight.w800,
                      color: FloColors.textPrimary,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Understand your emotions, cravings, and body\n'
                    'changes when you log your symptoms and cycle.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: FloColors.textBody,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      4,
                      (i) => Container(
                        width: 7,
                        height: 7,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i == 0
                              ? FloColors.textPrimary
                              : const Color(0xFFC8C8CE),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  FloGradientButton(
                    label: 'Get started!',
                    onPressed: onGetStarted,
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

class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 168,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: FloColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: FloColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _TrendLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final pts = [
      Offset(size.width * 0.05, size.height * 0.55),
      Offset(size.width * 0.25, size.height * 0.65),
      Offset(size.width * 0.45, size.height * 0.72),
      Offset(size.width * 0.65, size.height * 0.36),
      Offset(size.width * 0.85, size.height * 0.58),
      Offset(size.width * 0.96, size.height * 0.20),
    ];
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = FloColors.primaryPink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );
    for (final p in pts) {
      canvas.drawCircle(p, 3.5, Paint()..color = FloColors.primaryPink);
    }
  }

  @override
  bool shouldRepaint(covariant _TrendLinePainter oldDelegate) => false;
}
