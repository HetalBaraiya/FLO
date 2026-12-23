import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_mascot.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Image A Screen 4 (unselected) and Batch 3 Image 2 Screen 1 (selected):
/// Soft lavender-pink top header with progress bar, "Skip", mini Flori with
/// clipboard & pencil, and rounded white sheet containing 5 selectable cards
/// that expand into solid Flo pink with a helpful subtitle when selected.
class MainReasonsScreen extends StatefulWidget {
  const MainReasonsScreen({
    super.key,
    required this.onNext,
    required this.onSkip,
  });

  final ValueChanged<Set<String>> onNext;
  final VoidCallback onSkip;

  @override
  State<MainReasonsScreen> createState() => _MainReasonsScreenState();
}

class _ReasonItem {
  const _ReasonItem(this.title, this.subtitle);

  final String title;
  final String subtitle;
}

class _MainReasonsScreenState extends State<MainReasonsScreen> {
  static const List<_ReasonItem> _reasons = [
    _ReasonItem(
      'Knowing when my period is coming',
      "Flo helps you predict your next period, so you're never caught off guard.",
    ),
    _ReasonItem(
      'Seeing how pregnancy chances shift during my cycle',
      'Spot your fertile window clearly each month with smart predictions.',
    ),
    _ReasonItem(
      'Understanding my cycle after coming off birth control',
      'Track patterns as your body adjusts and finds its natural rhythm.',
    ),
    _ReasonItem(
      'Creating healthy habits to improve my cycle experience',
      'Get bite-sized daily tips for sleep, energy, and symptom relief.',
    ),
    _ReasonItem(
      'Learning about my cycle and symptoms',
      'Understand what your body is telling you in every phase.',
    ),
  ];

  final Set<String> _selected = {};

  void _toggle(String reason) {
    setState(() {
      if (_selected.contains(reason)) {
        _selected.remove(reason);
      } else {
        _selected.add(reason);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasSelection = _selected.isNotEmpty;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: Column(
          children: [
            // Soft pink/lavender sky header with progress bar & mini Flori
            SizedBox(
              height: MediaQuery.of(context).padding.top + 166,
              width: double.infinity,
              child: FloriSkyBackground(
                showSkyline: false,
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(56, 12, 16, 0),
                        child: Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: const LinearProgressIndicator(
                                  value: 0.28,
                                  minHeight: 4,
                                  backgroundColor: FloColors.progressTrack,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    FloColors.primaryPink,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            TextButton(
                              onPressed: widget.onSkip,
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: const Size(38, 32),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text(
                                'Skip',
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFFAFA7B0),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      const FloriMascot(
                        pose: FloriPose.clipboard,
                        height: 98,
                        showFeather: false,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Rounded white sheet body
            Expanded(
              child: Transform.translate(
                offset: const Offset(0, -16),
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: FloColors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 24),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 26),
                        child: Text(
                          'What are your main reasons for\nusing Flo?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 21.5,
                            fontWeight: FontWeight.w800,
                            color: FloColors.textPrimary,
                            letterSpacing: -0.4,
                            height: 1.24,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Choose all that apply.',
                        style: TextStyle(
                          fontSize: 14,
                          color: FloColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Selectable option cards
                      Expanded(
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                          itemCount: _reasons.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final item = _reasons[index];
                            final selected = _selected.contains(item.title);

                            return GestureDetector(
                              onTap: () => _toggle(item.title),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 18,
                                ),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? FloColors.primaryPink
                                      : FloColors.inputFill,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            item.title,
                                            style: TextStyle(
                                              fontSize: 14.5,
                                              fontWeight: selected
                                                  ? FontWeight.w600
                                                  : FontWeight.w500,
                                              color: selected
                                                  ? Colors.white
                                                  : FloColors.textBody,
                                              height: 1.32,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 14),
                                        AnimatedContainer(
                                          duration: const Duration(
                                            milliseconds: 180,
                                          ),
                                          width: 22,
                                          height: 22,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: selected
                                                ? Colors.white
                                                : Colors.transparent,
                                            border: Border.all(
                                              color: selected
                                                  ? Colors.white
                                                  : FloColors.radioBorder,
                                              width: 1.5,
                                            ),
                                          ),
                                          child: selected
                                              ? const Icon(
                                                  Icons.check_rounded,
                                                  size: 14,
                                                  color: FloColors.primaryPink,
                                                )
                                              : null,
                                        ),
                                      ],
                                    ),
                                    if (selected) ...[
                                      const SizedBox(height: 10),
                                      Text(
                                        item.subtitle,
                                        style: TextStyle(
                                          fontSize: 12.8,
                                          height: 1.36,
                                          color: Colors.white.withOpacity(0.92),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      // Bottom Next button appears/activates when selecting reasons
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        height: hasSelection ? 82 : 12,
                        alignment: Alignment.center,
                        child: hasSelection
                            ? FloPrimaryButton(
                                label: 'Next',
                                enabled: true,
                                onPressed: () => widget.onNext(_selected),
                              )
                            : const SizedBox.shrink(),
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
