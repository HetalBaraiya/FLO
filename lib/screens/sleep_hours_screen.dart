import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import 'sleep_intro_screen.dart';

/// Matches Batch 4 Image 1, Screen 4:
/// Deep purple header with progress bar, sleepy Flori, and rounded white sheet
/// asking "How many hours of sleep do you usually get?".
class SleepHoursScreen extends StatelessWidget {
  const SleepHoursScreen({
    super.key,
    required this.onSelect,
    this.onBack,
  });

  final ValueChanged<String> onSelect;
  final VoidCallback? onBack;

  static const List<String> _options = [
    'Less than 6 hours',
    '6–7 hours',
    '7–9 hours',
    'More than 9 hours',
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: Column(
          children: [
            // Deep royal purple header
            Container(
              height: MediaQuery.of(context).padding.top + 168,
              width: double.infinity,
              color: const Color(0xFF2E1454),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 6, 44, 0),
                      child: Row(
                        children: [
                          if (onBack != null)
                            IconButton(
                              onPressed: onBack,
                              icon: const Icon(
                                Icons.chevron_left_rounded,
                                size: 30,
                                color: Colors.white,
                              ),
                            )
                          else
                            const SizedBox(width: 48),
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: const LinearProgressIndicator(
                                value: 0.84,
                                minHeight: 4,
                                backgroundColor: Color(0xFF4D2F7A),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  FloColors.primaryPink,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 2),
                    const FloriSleepyMascot(height: 98),
                  ],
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
                  padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
                  child: Column(
                    children: [
                      const Text(
                        'How many hours of sleep do\nyou usually get?',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 21.5,
                          fontWeight: FontWeight.w800,
                          color: FloColors.textPrimary,
                          letterSpacing: -0.4,
                          height: 1.24,
                        ),
                      ),
                      const SizedBox(height: 26),
                      for (final option in _options) ...[
                        Material(
                          color: FloColors.inputFill,
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => onSelect(option),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 20,
                              ),
                              child: Text(
                                option,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: FloColors.textBody,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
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
