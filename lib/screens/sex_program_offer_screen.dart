import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Batch 6 Image 1, Screen 1:
/// "Have great sex every day of your cycle" dark plum offer card,
/// "Save 50% USD 59.98 USD 29.99", gradient "Continue" pill button.
class SexProgramOfferScreen extends StatelessWidget {
  const SexProgramOfferScreen({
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
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 18),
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
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF3E1938),
                          Color(0xFF2B1028),
                        ],
                      ),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Spacer(),
                        Align(
                          alignment: Alignment.topRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.local_fire_department_rounded,
                                color: Color(0xFFFFB24A),
                                size: 78,
                              ),
                              Icon(
                                Icons.auto_awesome_rounded,
                                color: Color(0xFFFFD580),
                                size: 28,
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        Text(
                          'Have great sex every\nday of your cycle',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: -0.4,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Made for you, created with sexperts',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: Color(0xFFD8BFD2),
                          ),
                        ),
                        SizedBox(height: 20),
                        _OfferBullet(
                          Icons.favorite_border_rounded,
                          'Experience more satisfying orgasms.',
                        ),
                        SizedBox(height: 12),
                        _OfferBullet(
                          Icons.local_fire_department_outlined,
                          'Boost sex drive and desire.',
                        ),
                        SizedBox(height: 12),
                        _OfferBullet(
                          Icons.auto_awesome_outlined,
                          'Increase self-love and partner intimacy.',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                // Save 50% price row
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A0A0C),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Save 50%',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'USD 59.98',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: FloColors.textMuted,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'USD 29.99',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: FloColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Onetime payment',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: FloColors.textMuted,
                  ),
                ),
                const SizedBox(height: 16),
                FloGradientButton(
                  label: 'Continue',
                  height: 50,
                  onPressed: onContinue,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Program available for 12 months',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: FloColors.textMuted,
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

class _OfferBullet extends StatelessWidget {
  const _OfferBullet(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFFF3D5EA)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12.8,
              color: Color(0xFFEDD8E7),
            ),
          ),
        ),
      ],
    );
  }
}
