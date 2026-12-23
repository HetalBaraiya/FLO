import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Batch 5 Image 3, Screen 1:
/// "One-time offer" with 77% OFF FOREVER gradient badge, $179.88 -> $39.99/year,
/// Free trial enabled toggle, 7-DAY FREE TRIAL Yearly Plan, and gradient CTA.
class OneTimeOfferScreen extends StatefulWidget {
  const OneTimeOfferScreen({
    super.key,
    required this.onStartTrial,
    required this.onClose,
  });

  final VoidCallback onStartTrial;
  final VoidCallback onClose;

  @override
  State<OneTimeOfferScreen> createState() => _OneTimeOfferScreenState();
}

class _OneTimeOfferScreenState extends State<OneTimeOfferScreen> {
  bool _trialEnabled = true;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 20),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: widget.onClose,
                    icon: const Icon(
                      Icons.close_rounded,
                      size: 26,
                      color: FloColors.textPrimary,
                    ),
                  ),
                ),
                const Text(
                  'One-time offer',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                const Spacer(),

                // Gradient "77% OFF FOREVER" badge
                Container(
                  width: 158,
                  height: 112,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF4F5FD5),
                        Color(0xFF9C35C6),
                        Color(0xFFED4A8B),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF9C35C6).withValues(alpha: 0.28),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '77% OFF',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                      Text(
                        'FOREVER',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Price row
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '\$179.88  ',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: FloColors.textPrimary,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      TextSpan(
                        text: '\$39.99/year',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: FloColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  "Once you close your one-time offer, it's gone!\n"
                  'Save 77% with yearly plan',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: FloColors.textBody,
                    height: 1.4,
                  ),
                ),
                const Spacer(),

                // Free trial enabled toggle
                GestureDetector(
                  onTap: () => setState(() => _trialEnabled = !_trialEnabled),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFEBF5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Free trial enabled',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w500,
                              color: FloColors.textPrimary,
                            ),
                          ),
                        ),
                        Icon(
                          _trialEnabled
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          size: 22,
                          color: _trialEnabled
                              ? const Color(0xFF7B57C9)
                              : FloColors.radioBorder,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // 7-day free trial Yearly Plan card
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3F7),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: FloColors.primaryPink,
                      width: 1.8,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ColoredBox(
                        color: FloColors.primaryPink,
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 4),
                          child: Text(
                            '7-DAY FREE TRIAL',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Yearly Plan',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: FloColors.textPrimary,
                                ),
                              ),
                            ),
                            Text(
                              '\$3.33 / mo',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: FloColors.textPrimary,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(
                              Icons.check_circle_rounded,
                              size: 20,
                              color: FloColors.primaryPink,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                FloGradientButton(
                  label: _trialEnabled ? 'Start 7-Day Free Trial' : 'Claim 77% Off',
                  subtitle: 'then \$39.99 / year',
                  height: 64,
                  onPressed: widget.onStartTrial,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
