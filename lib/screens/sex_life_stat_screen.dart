import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Batch 6 Image 1, Screen 2:
/// "Did you know? / Over 9 million people say Flo helps them improve their sex life"
/// with diverse stylized group illustration & pink "Continue" button.
class SexLifeStatScreen extends StatelessWidget {
  const SexLifeStatScreen({
    super.key,
    required this.onContinue,
    required this.onClose,
  });

  final VoidCallback onContinue;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 22),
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
                Expanded(
                  child: Center(
                    child: SizedBox(
                      width: 310,
                      height: 310,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomPaint(
                            size: const Size(310, 310),
                            painter: _CommunityPainter(),
                          ),
                          Positioned(
                            right: 88,
                            top: 108,
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: FloColors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.08),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: const FloFeatherMark(
                                size: 22,
                                color: FloColors.primaryPink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Text(
                  'Did you know?',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: FloColors.textMuted,
                  ),
                ),
                const SizedBox(height: 12),
                const Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 21.5,
                      fontWeight: FontWeight.w800,
                      color: FloColors.textPrimary,
                      letterSpacing: -0.4,
                      height: 1.25,
                    ),
                    children: [
                      TextSpan(text: 'Over '),
                      TextSpan(
                        text: '9 million people',
                        style: TextStyle(color: FloColors.primaryPink),
                      ),
                      TextSpan(
                        text: ' say Flo\nhelps them improve their sex life',
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 36),
                FloPrimaryButton(
                  label: 'Continue',
                  enabled: true,
                  width: double.infinity,
                  height: 50,
                  onPressed: onContinue,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CommunityPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft blue hijab silhouette (far left)
    canvas.drawCircle(
      Offset(w * 0.17, h * 0.30),
      44,
      Paint()..color = const Color(0xFFBBD3F2),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.02, h * 0.44, 88, 128),
        const Radius.circular(28),
      ),
      Paint()..color = const Color(0xFFBBD3F2),
    );
    canvas.drawCircle(
      Offset(w * 0.19, h * 0.30),
      26,
      Paint()..color = const Color(0xFFE9C2AE),
    );

    // Curly hair woman (back center-right)
    canvas.drawCircle(
      Offset(w * 0.68, h * 0.28),
      42,
      Paint()..color = const Color(0xFF3E2D24),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.56, h * 0.42, 86, 132),
        const Radius.circular(26),
      ),
      Paint()..color = const Color(0xFFF3E2DA),
    );
    canvas.drawCircle(
      Offset(w * 0.68, h * 0.31),
      25,
      Paint()..color = const Color(0xFFDDA88E),
    );

    // Blue top woman (far right)
    canvas.drawCircle(
      Offset(w * 0.90, h * 0.34),
      24,
      Paint()..color = const Color(0xFFF0C6B2),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.78, h * 0.46, 68, 120),
        const Radius.circular(22),
      ),
      Paint()..color = const Color(0xFF5382F2),
    );

    // Center woman with glasses & pink phone
    canvas.drawCircle(
      Offset(w * 0.44, h * 0.34),
      32,
      Paint()..color = const Color(0xFF6B3E2A),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.25, h * 0.47, 126, 140),
        const Radius.circular(32),
      ),
      Paint()..color = const Color(0xFF7D5570),
    );
    canvas.drawCircle(
      Offset(w * 0.45, h * 0.36),
      26,
      Paint()..color = const Color(0xFFD7A082),
    );
    // Pink phone in her hands
    canvas.save();
    canvas.translate(w * 0.52, h * 0.56);
    canvas.rotate(-0.18);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: 32, height: 56),
        const Radius.circular(6),
      ),
      Paint()..color = FloColors.primaryPink,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CommunityPainter oldDelegate) => false;
}
