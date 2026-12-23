import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 3 Image 1, Screen 1:
/// "Flo's tracked over 2.2 billion cycles" with sample calendar preview card
/// and floating "How my cycle impacts sex" card.
class CyclesTrackedScreen extends StatelessWidget {
  const CyclesTrackedScreen({
    super.key,
    required this.onNext,
    this.onBack,
  });

  final VoidCallback onNext;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: Column(
          children: [
            // Top soft pink-lavender showcase panel
            Expanded(
              flex: 6,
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
                      // Center sample calendar preview card
                      Center(
                        child: Container(
                          width: 248,
                          height: 292,
                          padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
                          decoration: BoxDecoration(
                            color: FloColors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              const Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _DayChip('M', '7'),
                                  _DayChip('TODAY', '8', active: true),
                                  _DayChip('W', '9'),
                                  _DayChip('T', '10'),
                                  _DayChip('F', '11', dotted: true),
                                  _DayChip('S', '12', dotted: true),
                                ],
                              ),
                              const Spacer(),
                              const Text(
                                'Period in',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w500,
                                  color: FloColors.textBody,
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                '3 days',
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w800,
                                  color: FloColors.textPrimary,
                                  letterSpacing: -0.6,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Low chance of getting pregnant',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: FloColors.textMuted,
                                ),
                              ),
                              const Spacer(),
                              const Text(
                                'NOTE: This is sample data',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: FloColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Floating pink "How my cycle impacts sex" card
                      Positioned(
                        right: 12,
                        bottom: 58,
                        child: Container(
                          width: 112,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD63B59),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.10),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'How my cycle\nimpacts sex',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  height: 1.25,
                                ),
                              ),
                              SizedBox(height: 8),
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: Color(0xFFFFB2C4),
                                child: Icon(
                                  Icons.favorite_rounded,
                                  color: Color(0xFFD63B59),
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Floating happy emoji badge bottom right
                      const Positioned(
                        right: 44,
                        bottom: 18,
                        child: CircleAvatar(
                          radius: 20,
                          backgroundColor: FloColors.white,
                          child: Text('😊', style: TextStyle(fontSize: 22)),
                        ),
                      ),
                      // Top-left heart icon badge
                      const Positioned(
                        left: 48,
                        top: 56,
                        child: CircleAvatar(
                          radius: 17,
                          backgroundColor: FloColors.white,
                          child: Icon(
                            Icons.favorite_border_rounded,
                            color: Color(0xFFD63B59),
                            size: 19,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom copy & CTA
            Expanded(
              flex: 4,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(26, 26, 26, 24),
                  child: Column(
                    children: [
                      const Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w800,
                            color: FloColors.textPrimary,
                            letterSpacing: -0.45,
                            height: 1.22,
                          ),
                          children: [
                            TextSpan(text: "Flo's tracked over "),
                            TextSpan(
                              text: '2.2\nbillion',
                              style: TextStyle(color: FloColors.primaryPink),
                            ),
                            TextSpan(text: ' cycles'),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        "Flo's much more than a period tracker. We'll help\n"
                        'you improve everything, from your symptoms to\n'
                        'your sex life.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.8,
                          color: FloColors.textMuted,
                          height: 1.42,
                        ),
                      ),
                      const Spacer(),
                      FloPrimaryButton(
                        label: 'Next',
                        enabled: true,
                        onPressed: onNext,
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

class _DayChip extends StatelessWidget {
  const _DayChip(
    this.weekday,
    this.day, {
    this.active = false,
    this.dotted = false,
  });

  final String weekday;
  final String day;
  final bool active;
  final bool dotted;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          weekday,
          style: TextStyle(
            fontSize: 7.5,
            fontWeight: FontWeight.w700,
            color: active ? FloColors.textPrimary : FloColors.textMuted,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: dotted
                ? Border.all(
                    color: FloColors.primaryPink.withOpacity(0.55),
                    width: 1.2,
                  )
                : null,
          ),
          child: Text(
            day,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: active ? FontWeight.w800 : FontWeight.w500,
              color: dotted ? FloColors.primaryPink : FloColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
