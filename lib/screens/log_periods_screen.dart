import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 3 Image 1, Screen 4:
/// "Log your periods to get accurate predictions" with "Works with Apple Health"
/// calendar card, pink "NEXT PERIOD" droplet pill, "Log past periods",
/// and "Import periods from Apple Health".
class LogPeriodsScreen extends StatelessWidget {
  const LogPeriodsScreen({
    super.key,
    required this.onLogPastPeriods,
    required this.onImportAppleHealth,
    this.onBack,
  });

  final VoidCallback onLogPastPeriods;
  final VoidCallback onImportAppleHealth;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: Column(
          children: [
            // Top soft lavender-pink header with calendar + Apple Health badge
            Expanded(
              flex: 5,
              child: FloriSkyBackground(
                showSkyline: false,
                child: SafeArea(
                  bottom: false,
                  child: Stack(
                    children: [
                      if (onBack != null)
                        Positioned(
                          left: 8,
                          top: 4,
                          child: IconButton(
                            onPressed: onBack,
                            icon: const Icon(
                              Icons.chevron_left_rounded,
                              size: 30,
                              color: FloColors.textPrimary,
                            ),
                          ),
                        ),
                      Center(
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.topCenter,
                          children: [
                            // White calendar card
                            Container(
                              width: 288,
                              margin: const EdgeInsets.only(top: 18),
                              padding:
                                  const EdgeInsets.fromLTRB(18, 34, 18, 24),
                              decoration: BoxDecoration(
                                color: FloColors.white,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 18,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      _TinyHeader('M'),
                                      _TinyHeader('T'),
                                      _TinyHeader('W'),
                                      _TinyHeader('T'),
                                      _TinyHeader('F'),
                                      _TinyHeader('S'),
                                      _TinyHeader('S'),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  // Gray & teal cycle dots
                                  _DotRow(
                                    colors: const [
                                      Colors.transparent,
                                      Colors.transparent,
                                      Colors.transparent,
                                      Colors.transparent,
                                      Color(0xFFD6D6DC),
                                      Color(0xFFD6D6DC),
                                      Color(0xFFD6D6DC),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  const _DotRow(
                                    colors: [
                                      Color(0xFFD6D6DC),
                                      Color(0xFF0A9F91),
                                      Color(0xFF0A9F91),
                                      Color(0xFF0A9F91),
                                      Color(0xFF0A9F91),
                                      Color(0xFF0A9F91),
                                      Color(0xFF0A9F91),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  const _DotRow(
                                    colors: [
                                      Color(0xFF0A9F91),
                                      Color(0xFF0A9F91),
                                      Color(0xFFD6D6DC),
                                      Color(0xFFD6D6DC),
                                      Color(0xFFD6D6DC),
                                      Color(0xFFD6D6DC),
                                      Color(0xFFD6D6DC),
                                    ],
                                  ),
                                  const SizedBox(height: 18),
                                  // Period droplets row with "NEXT PERIOD" badge
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Transform.translate(
                                        offset: const Offset(-4, 0),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: FloColors.primaryPink,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: const Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                'NEXT\nPERIOD',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 7.2,
                                                  fontWeight: FontWeight.w800,
                                                  color: Colors.white,
                                                  height: 1.05,
                                                ),
                                              ),
                                              SizedBox(height: 4),
                                              Icon(
                                                Icons.water_drop_rounded,
                                                size: 16,
                                                color: Colors.white,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      for (var i = 0; i < 4; i++)
                                        const Icon(
                                          Icons.water_drop_rounded,
                                          size: 20,
                                          color: FloColors.primaryPink,
                                        ),
                                      const _CircleDot(Color(0xFFD6D6DC)),
                                      const _CircleDot(Color(0xFFD6D6DC)),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Floating "Works with Apple Health" pill badge
                            Positioned(
                              top: 0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: FloColors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xFF222226),
                                    width: 1.0,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.06),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.favorite_rounded,
                                      color: FloColors.primaryPink,
                                      size: 20,
                                    ),
                                    SizedBox(width: 8),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Works with',
                                          style: TextStyle(
                                            fontSize: 8.5,
                                            color: FloColors.textBody,
                                            height: 1.0,
                                          ),
                                        ),
                                        Text(
                                          'Apple Health',
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w700,
                                            color: FloColors.textPrimary,
                                            height: 1.15,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom title, copy & 2 action pills
            Expanded(
              flex: 5,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(26, 30, 26, 26),
                  child: Column(
                    children: [
                      const Text(
                        'Log your periods to get\naccurate predictions',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22.5,
                          fontWeight: FontWeight.w800,
                          color: FloColors.textPrimary,
                          letterSpacing: -0.45,
                          height: 1.24,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        '90% of users say Flo accurately predicts the start\n'
                        'of their period.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.8,
                          color: FloColors.textMuted,
                          height: 1.4,
                        ),
                      ),
                      const Spacer(),
                      FloPrimaryButton(
                        label: 'Log past periods',
                        enabled: true,
                        width: 196,
                        height: 50,
                        onPressed: onLogPastPeriods,
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: 264,
                        height: 46,
                        child: TextButton(
                          onPressed: onImportAppleHealth,
                          style: TextButton.styleFrom(
                            backgroundColor: FloColors.inputFill,
                            foregroundColor: FloColors.textPrimary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: const Text(
                            'Import periods from Apple Health',
                            style: TextStyle(
                              fontSize: 13.5,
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

class _TinyHeader extends StatelessWidget {
  const _TinyHeader(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 22,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 8.5,
          fontWeight: FontWeight.w700,
          color: FloColors.textMuted,
        ),
      ),
    );
  }
}

class _DotRow extends StatelessWidget {
  const _DotRow({required this.colors});

  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: colors.map((c) => _CircleDot(c)).toList(),
    );
  }
}

class _CircleDot extends StatelessWidget {
  const _CircleDot(this.color);

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
