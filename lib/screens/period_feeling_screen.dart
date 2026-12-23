import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/flori_mascot.dart';
import '../widgets/flori_sky_background.dart';

/// Matches Batch 3 Image 2, Screens 3 (unselected) & 4 (selected):
/// "How do you feel about your period, <Name>?" with emoji option cards
/// that expand in solid Flo pink with an educational stat on selection.
class PeriodFeelingScreen extends StatefulWidget {
  const PeriodFeelingScreen({
    super.key,
    required this.userName,
    required this.onNext,
    required this.onSkip,
  });

  final String userName;
  final ValueChanged<String?> onNext;
  final VoidCallback onSkip;

  @override
  State<PeriodFeelingScreen> createState() => _PeriodFeelingScreenState();
}

class _FeelingOption {
  const _FeelingOption(this.label, this.statText);

  final String label;
  final String statText;
}

class _PeriodFeelingScreenState extends State<PeriodFeelingScreen> {
  static const List<_FeelingOption> _options = [
    _FeelingOption(
      "It's a love-hate relationship 🙂",
      'Tracking moods and energy can help you plan around your toughest days.',
    ),
    _FeelingOption(
      'Embarrassed 😳',
      'You are not alone — millions of Flo users learn about their bodies judgment-free.',
    ),
    _FeelingOption(
      'I hate it 😡',
      'Flo helps you flag tough symptoms early so you can feel more in control.',
    ),
    _FeelingOption(
      'I want to understand it better 🤔',
      '89% of Flo users say Flo has helped them feel more informed and educated about their cycle health.*',
    ),
    _FeelingOption(
      "We've become friends 😊",
      "Love that energy! Let's keep your cycle and well-being synced together.",
    ),
  ];

  String? _selected;

  @override
  Widget build(BuildContext context) {
    final displayName =
        widget.userName.trim().isEmpty ? 'friend' : widget.userName.trim();
    final hasSelection = _selected != null;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: Column(
          children: [
            // Soft pink header with progress bar & mini Flori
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
                                  value: 0.42,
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

            // Rounded white sheet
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
                      const SizedBox(height: 26),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 26),
                        child: Text(
                          'How do you feel about your\nperiod, $displayName?',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 21.5,
                            fontWeight: FontWeight.w800,
                            color: FloColors.textPrimary,
                            letterSpacing: -0.4,
                            height: 1.24,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),

                      Expanded(
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                          itemCount: _options.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final item = _options[index];
                            final selected = _selected == item.label;

                            return GestureDetector(
                              onTap: () =>
                                  setState(() => _selected = item.label),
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
                                    Text(
                                      item.label,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: selected
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                        color: selected
                                            ? Colors.white
                                            : FloColors.textBody,
                                      ),
                                    ),
                                    if (selected) ...[
                                      const SizedBox(height: 10),
                                      Text(
                                        item.statText,
                                        style: TextStyle(
                                          fontSize: 12.8,
                                          height: 1.38,
                                          color: Colors.white.withOpacity(0.94),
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
