import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 4 Image 2, Screen 4:
/// "Supercharge your sex lives with Flo for Partners" with stylized couple
/// illustration, speech bubble, 3 pink checkmark bullets, and 2 pill actions.
class FloForPartnersScreen extends StatelessWidget {
  const FloForPartnersScreen({
    super.key,
    required this.onInvite,
    required this.onDecline,
  });

  final VoidCallback onInvite;
  final VoidCallback onDecline;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: Column(
          children: [
            // Top soft lavender-pink couple illustration panel
            Expanded(
              flex: 46,
              child: FloriSkyBackground(
                showSkyline: false,
                child: SafeArea(
                  bottom: false,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      const _CoupleIllustration(),
                      // Speech bubble top-right
                      Positioned(
                        right: 16,
                        top: 22,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: FloColors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Text(
                            'How can I\nsupport her\nbetter?',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: FloColors.textPrimary,
                              height: 1.22,
                            ),
                          ),
                        ),
                      ),
                      // Floating pink Flo feather icon bubble between them
                      Positioned(
                        top: 126,
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: FloColors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: const FloFeatherMark(
                            size: 26,
                            color: FloColors.primaryPink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom benefits copy & buttons
            Expanded(
              flex: 54,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(26, 20, 26, 20),
                  child: Column(
                    children: [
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
                            TextSpan(text: 'Supercharge your sex lives with\n'),
                            TextSpan(
                              text: 'Flo for Partners',
                              style: TextStyle(color: FloColors.primaryPink),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 22),
                      const _BenefitRow(
                        "Share your cycle phase predictions so he's\nempowered to support you.",
                      ),
                      const SizedBox(height: 12),
                      const _BenefitRow('Tune him into your sex drive.'),
                      const SizedBox(height: 12),
                      const _BenefitRow(
                        'Boost your connection and communication.',
                      ),
                      const Spacer(),
                      FloPrimaryButton(
                        label: 'Invite my partner',
                        enabled: true,
                        width: 196,
                        height: 48,
                        onPressed: onInvite,
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: 196,
                        height: 44,
                        child: TextButton(
                          onPressed: onDecline,
                          style: TextButton.styleFrom(
                            backgroundColor: FloColors.inputFill,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: const Text(
                            "I'm not interested",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: FloColors.textPrimary,
                            ),
                          ),
                        ),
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

class _BenefitRow extends StatelessWidget {
  const _BenefitRow(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 1, right: 12),
          width: 22,
          height: 22,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: FloColors.primaryPink,
          ),
          child: const Icon(
            Icons.check_rounded,
            size: 14,
            color: Colors.white,
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13.8,
              color: FloColors.textBody,
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }
}

class _CoupleIllustration extends StatelessWidget {
  const _CoupleIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 310,
      height: 280,
      child: CustomPaint(painter: _CouplePainter()),
    );
  }
}

class _CouplePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Partner left (woman with dark curly hair, lime pants, white top)
    final leftHair = Paint()..color = const Color(0xFF1E1A20);
    canvas.drawCircle(Offset(w * 0.28, h * 0.24), 34, leftHair);
    final leftSkin = Paint()..color = const Color(0xFF9C664C);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.29, h * 0.26), width: 42, height: 48),
      leftSkin,
    );
    // White tank top
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.19, h * 0.38, 62, 74),
        const Radius.circular(18),
      ),
      Paint()..color = FloColors.white,
    );
    // Bright lime green pants
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.17, h * 0.62, 76, 110),
        const Radius.circular(18),
      ),
      Paint()..color = const Color(0xFFA6EB3C),
    );
    // Phone in hand (lavender)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.38, h * 0.56, 20, 36),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFFA3A7F0),
    );

    // Partner right (man in teal t-shirt holding dark phone)
    final rightHair = Paint()..color = const Color(0xFF8C5D43);
    canvas.drawCircle(Offset(w * 0.69, h * 0.24), 30, rightHair);
    final rightSkin = Paint()..color = const Color(0xFFDAA48C);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.68, h * 0.26), width: 44, height: 50),
      rightSkin,
    );
    // Teal t-shirt
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.54, h * 0.39, 98, 128),
        const Radius.circular(24),
      ),
      Paint()..color = const Color(0xFF66A49B),
    );
    // Dark gray pants
    canvas.drawRect(
      Rect.fromLTWH(w * 0.56, h * 0.80, 92, 60),
      Paint()..color = const Color(0xFF28282D),
    );
    // Phone in hand
    canvas.save();
    canvas.translate(w * 0.58, h * 0.57);
    canvas.rotate(-0.3);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: 20, height: 38),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFF1F1F24),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CouplePainter oldDelegate) => false;
}
