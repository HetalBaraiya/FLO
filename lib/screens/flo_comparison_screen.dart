import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_mascot.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 4 Image 3, Screen 3:
/// "When you Flo, you know" comparing "Without Flo" (gray card, minus icons,
/// sad gray battery) vs "With Flo" (blush card, green checkmarks, superhero Flori).
class FloComparisonScreen extends StatelessWidget {
  const FloComparisonScreen({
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
                const SizedBox(height: 36),
                const Text(
                  'When you Flo, you know',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22.5,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.45,
                  ),
                ),
                const SizedBox(height: 30),

                // Side-by-side comparison cards
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Left: Without Flo
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(top: 32, bottom: 26),
                            padding: const EdgeInsets.fromLTRB(12, 22, 12, 14),
                            decoration: BoxDecoration(
                              color: FloColors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  'Without Flo',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFFB4B4BA),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                const _ComparisonRow(
                                  text: 'Wondering when your period is coming',
                                  positive: false,
                                ),
                                const _ComparisonRow(
                                  text:
                                      'Not sure if your cycle symptoms are normal',
                                  positive: false,
                                ),
                                const _ComparisonRow(
                                  text:
                                      'Unsure how your cycle impacts your life',
                                  positive: false,
                                ),
                                const _ComparisonRow(
                                  text:
                                      'Worried about late periods or pregnancy',
                                  positive: false,
                                ),
                                const Spacer(),
                                Container(
                                  width: 62,
                                  height: 82,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFCCCCD4),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      '😢',
                                      style: TextStyle(fontSize: 30),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),

                        // Right: With Flo
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.fromLTRB(12, 24, 12, 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF0F5),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: FloColors.primaryPink.withOpacity(0.12),
                                  blurRadius: 16,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: const Column(
                              children: [
                                Text(
                                  'With Flo',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    color: FloColors.primaryPink,
                                  ),
                                ),
                                SizedBox(height: 20),
                                _ComparisonRow(
                                  text: 'Prepared for your period',
                                  positive: true,
                                ),
                                _ComparisonRow(
                                  text: "Aware of what's normal for you",
                                  positive: true,
                                ),
                                _ComparisonRow(
                                  text:
                                      'Feel supercharged with your well-being battery',
                                  positive: true,
                                ),
                                _ComparisonRow(
                                  text:
                                      'Having great sex and sleeping better!',
                                  positive: true,
                                ),
                                Spacer(),
                                FloriMascot(
                                  pose: FloriPose.cheering,
                                  height: 112,
                                  showFeather: false,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(bottom: 26),
                  child: FloPrimaryButton(
                    label: "Let's do this!",
                    enabled: true,
                    width: 168,
                    height: 50,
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

class _ComparisonRow extends StatelessWidget {
  const _ComparisonRow({
    required this.text,
    required this.positive,
  });

  final String text;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 1, right: 8),
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  positive ? const Color(0xFF42A847) : const Color(0xFFB4B4BA),
            ),
            child: Icon(
              positive ? Icons.check_rounded : Icons.remove_rounded,
              size: 11,
              color: Colors.white,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: FloColors.textBody,
                height: 1.32,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
