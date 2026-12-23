import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';

/// Matches Batch 6 Image 1, Screen 3:
/// "#1 women's health app*" with soft laurel sprigs, "Take control of your health",
/// and Apple / Google / Email auth buttons.
class TakeControlScreen extends StatelessWidget {
  const TakeControlScreen({
    super.key,
    required this.onContinueWithEmail,
    required this.onSocialAuth,
    required this.onClose,
  });

  final VoidCallback onContinueWithEmail;
  final VoidCallback onSocialAuth;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 26),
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
                const SizedBox(height: 18),

                // Pink #1 women's health app badge
                const Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '#',
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFF26C95),
                          ),
                        ),
                        Text(
                          '1',
                          style: TextStyle(
                            fontSize: 94,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFF26C95),
                            height: 0.9,
                            letterSpacing: -4,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text(
                      "women's\nhealth app*",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFF26C95),
                        height: 1.15,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 44),
                const Text(
                  'Take control of your health',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.35,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  '90% of users say Flo accurately predicts the start\n'
                  'of their period.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: FloColors.textMuted,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Based on a 2021 survey of 2k Flo users',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: FloColors.textMuted,
                  ),
                ),

                const Spacer(),

                // Continue with Apple
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: onSocialAuth,
                    icon: const Icon(Icons.apple_rounded, size: 22),
                    label: const Text(
                      'Continue with Apple',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0A0A0C),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Continue with Google
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: TextButton.icon(
                    onPressed: onSocialAuth,
                    icon: const Text(
                      'G',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF4285F4),
                      ),
                    ),
                    label: const Text(
                      'Continue with Google',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: FloColors.textPrimary,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: FloColors.inputFill,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Continue with email
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: TextButton.icon(
                    onPressed: onContinueWithEmail,
                    icon: const Icon(
                      Icons.mail_rounded,
                      size: 20,
                      color: FloColors.textPrimary,
                    ),
                    label: const Text(
                      'Continue with email',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: FloColors.textPrimary,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: FloColors.inputFill,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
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
