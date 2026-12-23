import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Batch 4 Image 2, Screens 2 (unselected) & 3 (selected):
/// "<Name>, how do you feel today?" with 3x2 circular pastel symptom icons
/// and "Apply the symptoms" pink pill button once selected.
class SymptomsScreen extends StatefulWidget {
  const SymptomsScreen({
    super.key,
    required this.userName,
    required this.onApply,
    required this.onSkip,
  });

  final String userName;
  final ValueChanged<Set<String>> onApply;
  final VoidCallback onSkip;

  @override
  State<SymptomsScreen> createState() => _SymptomsScreenState();
}

class _SymptomOption {
  const _SymptomOption({
    required this.label,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
  });

  final String label;
  final IconData icon;
  final Color bgColor;
  final Color iconColor;
}

class _SymptomsScreenState extends State<SymptomsScreen> {
  static const List<_SymptomOption> _options = [
    _SymptomOption(
      label: 'Cramps',
      icon: Icons.bolt_rounded,
      bgColor: Color(0xFFF3E2F0),
      iconColor: Color(0xFFC25C8B),
    ),
    _SymptomOption(
      label: 'Fatigue',
      icon: Icons.battery_2_bar_rounded,
      bgColor: Color(0xFFF5E5F1),
      iconColor: Color(0xFFE05285),
    ),
    _SymptomOption(
      label: 'Bloating',
      icon: Icons.bubble_chart_rounded,
      bgColor: Color(0xFFEEE0F2),
      iconColor: Color(0xFF9B59B6),
    ),
    _SymptomOption(
      label: 'Tender breasts',
      icon: Icons.favorite_rounded,
      bgColor: Color(0xFFF6E3EE),
      iconColor: Color(0xFFD84B84),
    ),
    _SymptomOption(
      label: 'Backache',
      icon: Icons.accessibility_new_rounded,
      bgColor: Color(0xFFF1E3EE),
      iconColor: Color(0xFFB55188),
    ),
    _SymptomOption(
      label: 'None of these',
      icon: Icons.block_rounded,
      bgColor: Color(0xFFF0F0F3),
      iconColor: Color(0xFF4A4A52),
    ),
  ];

  final Set<String> _selected = {};

  void _toggle(String label) {
    setState(() {
      if (label == 'None of these') {
        _selected
          ..clear()
          ..add(label);
        return;
      }
      _selected.remove('None of these');
      if (_selected.contains(label)) {
        _selected.remove(label);
      } else {
        _selected.add(label);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final displayName =
        widget.userName.trim().isEmpty ? 'friend' : widget.userName.trim();
    final hasSelection = _selected.isNotEmpty;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Top-right Skip
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 6, right: 14),
                  child: TextButton(
                    onPressed: widget.onSkip,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: FloColors.skipGray,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Your cycle can impact how you feel.',
                style: TextStyle(
                  fontSize: 14,
                  color: FloColors.textMuted,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  '$displayName, how do you feel today?',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22.5,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.45,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'Select your symptoms',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: FloColors.textPrimary,
                ),
              ),
              const SizedBox(height: 22),

              // 3x2 symptom circles grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _options.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 18,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.90,
                  ),
                  itemBuilder: (context, index) {
                    final item = _options[index];
                    final selected = _selected.contains(item.label);

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _toggle(item.label),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                width: 68,
                                height: 68,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: item.bgColor,
                                  border: Border.all(
                                    color: selected
                                        ? const Color(0xFF7B2B6E)
                                        : Colors.transparent,
                                    width: 2.0,
                                  ),
                                ),
                                child: Icon(
                                  item.icon,
                                  size: 32,
                                  color: item.iconColor,
                                ),
                              ),
                              if (selected)
                                Positioned(
                                  right: -2,
                                  bottom: -2,
                                  child: Container(
                                    width: 22,
                                    height: 22,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: const Color(0xFF7B2B6E),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.check_rounded,
                                      size: 13,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.label,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight:
                                  selected ? FontWeight.w700 : FontWeight.w500,
                              color: FloColors.textBody,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 220),
                opacity: hasSelection ? 1.0 : 0.0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: FloPrimaryButton(
                    label: 'Apply the symptoms',
                    enabled: hasSelection,
                    width: double.infinity,
                    height: 52,
                    onPressed: () => widget.onApply(_selected),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
