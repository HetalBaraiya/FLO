import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/goal_badge_icons.dart';

/// Matches Image C, Screens 3 (unselected) & 4 (selected with pink border + Next):
/// "What can we help you do?" 2x4 grid with top-right "Log in".
class GoalsSelectionScreen extends StatefulWidget {
  const GoalsSelectionScreen({
    super.key,
    required this.onNext,
    this.onLoginTap,
  });

  final ValueChanged<Set<FloGoalType>> onNext;
  final VoidCallback? onLoginTap;

  @override
  State<GoalsSelectionScreen> createState() => _GoalsSelectionScreenState();
}

class _GoalOption {
  const _GoalOption(this.type, this.label);

  final FloGoalType type;
  final String label;
}

class _GoalsSelectionScreenState extends State<GoalsSelectionScreen> {
  static const List<_GoalOption> _options = [
    _GoalOption(FloGoalType.getPregnant, 'Get pregnant'),
    _GoalOption(FloGoalType.alreadyPregnant, "I'm already pregnant"),
    _GoalOption(FloGoalType.trackPeriod, 'Track my period'),
    _GoalOption(FloGoalType.chargeWellBeing, 'Charge my well-being'),
    _GoalOption(FloGoalType.manageWeight, 'Manage my weight'),
    _GoalOption(FloGoalType.enhanceSexLife, 'Enhance my sex life'),
    _GoalOption(FloGoalType.decodeDischarge, 'Decode my discharge'),
    _GoalOption(FloGoalType.exploreContraception, 'Explore contraception'),
  ];

  final Set<FloGoalType> _selected = {};

  void _toggle(FloGoalType type) {
    setState(() {
      if (_selected.contains(type)) {
        _selected.remove(type);
      } else {
        _selected.add(type);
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
        body: SafeArea(
          child: Column(
            children: [
              // Top-right Log in button
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 6, right: 12),
                  child: TextButton(
                    onPressed: widget.onLoginTap ?? () => widget.onNext(_selected),
                    child: const Text(
                      'Log in',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: FloColors.textMuted,
                      ),
                    ),
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Text(
                      'What can we help you do?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                        color: FloColors.textPrimary,
                        letterSpacing: -0.45,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Choose as many as you'd like.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: FloColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 2x4 Goal grid
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  physics: const BouncingScrollPhysics(),
                  itemCount: _options.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.24,
                  ),
                  itemBuilder: (context, index) {
                    final option = _options[index];
                    final isSelected = _selected.contains(option.type);

                    return GestureDetector(
                      onTap: () => _toggle(option.type),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: FloColors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected
                                ? FloColors.primaryPink
                                : FloColors.cardBorder,
                            width: isSelected ? 1.8 : 1.0,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GoalBadgeIcon(
                              type: option.type,
                              size: 56,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              option.label,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                                color: FloColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Bottom Next pill button (visible once at least 1 card is selected)
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                height: hasSelection ? 84 : 18,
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
    );
  }
}
