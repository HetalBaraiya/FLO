import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Batch 5 Image 1, Screen 4:
/// "A gift just for you" yellow gift box with purple bow, sparkles, and
/// peach-pink-purple gradient "Open now" button.
class GiftOfferScreen extends StatelessWidget {
  const GiftOfferScreen({
    super.key,
    required this.onOpen,
    required this.onClose,
  });

  final VoidCallback onOpen;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: onClose,
                    icon: const Icon(
                      Icons.close_rounded,
                      size: 26,
                      color: FloColors.textPrimary,
                    ),
                  ),
                ),
                const Spacer(flex: 2),
                // Gift box illustration with sparkles
                SizedBox(
                  width: 240,
                  height: 190,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Positioned(
                        left: 16,
                        top: 38,
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          size: 24,
                          color: Color(0xFFDF3D8A),
                        ),
                      ),
                      const Positioned(
                        right: 14,
                        top: 28,
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          size: 26,
                          color: Color(0xFF6B5EE0),
                        ),
                      ),
                      const Positioned(
                        left: 34,
                        bottom: 24,
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: Color(0xFFF6A56F),
                        ),
                      ),
                      const Positioned(
                        right: 28,
                        bottom: 22,
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          size: 20,
                          color: Color(0xFFDF3D8A),
                        ),
                      ),
                      CustomPaint(
                        size: const Size(150, 150),
                        painter: _GiftBoxPainter(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'A gift just for you',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Open the box to reveal your offer.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.5,
                    color: FloColors.textBody,
                  ),
                ),
                const Spacer(flex: 3),
                FloGradientButton(
                  label: 'Open now',
                  onPressed: onOpen,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GiftBoxPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Yellow box base
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.42, w * 0.72, h * 0.48),
        const Radius.circular(6),
      ),
      Paint()..color = const Color(0xFFFCE253),
    );
    // Vertical ribbon
    canvas.drawRect(
      Rect.fromLTWH(w * 0.44, h * 0.42, w * 0.12, h * 0.48),
      Paint()..color = const Color(0xFFE071B0),
    );

    // Slightly lifted tilted lid
    canvas.save();
    canvas.translate(w * 0.50, h * 0.34);
    canvas.rotate(-0.08);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: w * 0.78, height: h * 0.18),
        const Radius.circular(6),
      ),
      Paint()..color = const Color(0xFFFFEA6D),
    );
    canvas.drawRect(
      Rect.fromCenter(center: Offset.zero, width: w * 0.12, height: h * 0.18),
      Paint()..color = const Color(0xFF9C46C6),
    );
    // Purple & pink bow loops
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-w * 0.14, -h * 0.14),
        width: w * 0.24,
        height: h * 0.16,
      ),
      Paint()
        ..color = const Color(0xFFEA458C)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.14, -h * 0.14),
        width: w * 0.24,
        height: h * 0.16,
      ),
      Paint()
        ..color = const Color(0xFF9C35C6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GiftBoxPainter oldDelegate) => false;
}
