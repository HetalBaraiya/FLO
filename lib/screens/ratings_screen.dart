import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 3 Image 1, Screen 2:
/// "Over 7 million 5-star ratings" with 4 staggered user review cards,
/// pink laurel-wreath badge, and 5 golden stars.
class RatingsScreen extends StatelessWidget {
  const RatingsScreen({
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
                const SizedBox(height: 18),
                // Top 2 staggered reviews
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: _ReviewCard(
                          initial: 'C',
                          author: 'Hymmyo',
                          text:
                              'THE MOST ACCURATE EVER! I can\'t believe how '
                              'accurate this app is!! It almost knows to the '
                              'minute honestly.',
                          width: 245,
                        ),
                      ),
                      SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: _ReviewCard(
                          initial: 'K',
                          author: 'stargirl michaela',
                          text:
                              '"I understand my body so much more now thanks '
                              'to Flo, truly a game changer!"',
                          width: 238,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Center pink laurel badge + 7 million + 5 stars
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const _LaurelBranch(mirrored: false),
                        const SizedBox(width: 8),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Over',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: FloColors.primaryPink,
                              ),
                            ),
                            const Text(
                              '7 million',
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w900,
                                color: FloColors.primaryPink,
                                letterSpacing: -0.8,
                                height: 1.05,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              '5-star ratings',
                              style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w800,
                                color: FloColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: List.generate(
                                5,
                                (_) => const Icon(
                                  Icons.star_rounded,
                                  size: 24,
                                  color: Color(0xFFFFB81C),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'on App store and Google Play',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: FloColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 8),
                        const _LaurelBranch(mirrored: true),
                      ],
                    ),
                  ),
                ),

                const Spacer(),

                // Bottom 2 staggered reviews
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: _ReviewCard(
                          initial: 'S',
                          author: 'kcdb513',
                          text:
                              'I find this app extremely helpful, it actually '
                              'helped me realize that a lot of my symptoms '
                              'were irregular.',
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _ReviewCard(
                          initial: 'R',
                          author: 'hehejjskz',
                          text:
                              'Amazing app! I know where I am with my cycle, '
                              'its like magic!',
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
                FloPrimaryButton(
                  label: 'Next',
                  enabled: true,
                  onPressed: onNext,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.initial,
    required this.author,
    required this.text,
    this.width,
  });

  final String initial;
  final String author;
  final String text;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: FloColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 11.2,
              color: FloColors.textBody,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 10,
                backgroundColor: FloColors.primaryPink,
                child: Text(
                  initial,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  author,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: FloColors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LaurelBranch extends StatelessWidget {
  const _LaurelBranch({required this.mirrored});

  final bool mirrored;

  @override
  Widget build(BuildContext context) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()..scale(mirrored ? -1.0 : 1.0, 1.0),
      child: SizedBox(
        width: 34,
        height: 110,
        child: CustomPaint(painter: _LaurelPainter()),
      ),
    );
  }
}

class _LaurelPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final paint = Paint()
      ..color = FloColors.primaryPink
      ..style = PaintingStyle.fill;

    // Curved delicate stem
    final stem = Path()
      ..moveTo(w * 0.85, h * 0.96)
      ..quadraticBezierTo(w * 0.12, h * 0.55, w * 0.55, h * 0.08);
    canvas.drawPath(
      stem,
      Paint()
        ..color = FloColors.primaryPink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );

    // Small laurel leaves along the curve
    final points = [
      Offset(w * 0.58, h * 0.80),
      Offset(w * 0.42, h * 0.66),
      Offset(w * 0.34, h * 0.50),
      Offset(w * 0.36, h * 0.34),
      Offset(w * 0.46, h * 0.20),
    ];
    for (final pt in points) {
      canvas.save();
      canvas.translate(pt.dx - 5, pt.dy);
      canvas.rotate(-0.6);
      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: 12, height: 5),
        paint,
      );
      canvas.restore();
      canvas.save();
      canvas.translate(pt.dx + 6, pt.dy + 2);
      canvas.rotate(0.5);
      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: 11, height: 5),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _LaurelPainter oldDelegate) => false;
}
