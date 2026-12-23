import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Batch 5 Image 2 Screen 1 ("Choose your plan") and
/// Image 1 Screens 1-2 ("All plans and trials" bottom sheet with loading support).
class ChoosePlanScreen extends StatefulWidget {
  const ChoosePlanScreen({
    super.key,
    required this.onContinue,
    required this.onLimitedAccess,
  });

  final VoidCallback onContinue;
  final VoidCallback onLimitedAccess;

  @override
  State<ChoosePlanScreen> createState() => _ChoosePlanScreenState();
}

class _ChoosePlanScreenState extends State<ChoosePlanScreen> {
  bool _trialEnabled = false;
  int _selectedPlan = 0; // 0: Yearly, 1: Family, 2: Monthly

  void _showAllPlansSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: FloColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        int sheetPlan = _selectedPlan;
        bool sheetTrial = true;
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      '14-Day Free Trial',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: FloColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _PlanCard(
                      title: 'Yearly Plan',
                      subtitle: '12 mo • \$59.99',
                      price: '\$5 / mo',
                      selected: sheetTrial && sheetPlan == 0,
                      onTap: () => setSheetState(() {
                        sheetTrial = true;
                        sheetPlan = 0;
                      }),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'No free trial',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: FloColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _PlanCard(
                      title: 'Yearly Plan',
                      subtitle: '12 mo • \$59.99',
                      price: '\$5 / mo',
                      badge: 'MOST POPULAR',
                      selected: !sheetTrial && sheetPlan == 0,
                      onTap: () => setSheetState(() {
                        sheetTrial = false;
                        sheetPlan = 0;
                      }),
                    ),
                    const SizedBox(height: 8),
                    _PlanCard(
                      title: 'Flo Family plan',
                      subtitle: '1-6 MEMBERS\n12 mo • \$79.99',
                      price: '\$6.67 / mo',
                      selected: sheetPlan == 1,
                      onTap: () => setSheetState(() {
                        sheetTrial = false;
                        sheetPlan = 1;
                      }),
                    ),
                    const SizedBox(height: 8),
                    _PlanCard(
                      title: 'Monthly',
                      subtitle: '',
                      price: '\$14.99 / mo',
                      selected: sheetPlan == 2,
                      onTap: () => setSheetState(() {
                        sheetTrial = false;
                        sheetPlan = 2;
                      }),
                    ),
                    const SizedBox(height: 18),
                    FloPrimaryButton(
                      label: sheetTrial ? 'Start 14-Day Free Trial' : 'Continue',
                      enabled: true,
                      width: double.infinity,
                      height: 50,
                      onPressed: () {
                        Navigator.of(sheetCtx).pop();
                        widget.onContinue();
                      },
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () => Navigator.of(sheetCtx).pop(),
                      child: const Text(
                        'Go back',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: FloColors.textPrimary,
                        ),
                      ),
                    ),
                    const Text(
                      'Subscribe in the App Store',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: FloColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: Column(
              children: [
                // Top-right Restore
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: widget.onContinue,
                    child: const Text(
                      'Restore',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w500,
                        color: FloColors.textMuted,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Choose your plan',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (_) => const Icon(
                      Icons.star_rounded,
                      size: 26,
                      color: Color(0xFFFFB21A),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  '“Best app I love this app and all the insight it gives\n'
                  'on health and your body.”',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: FloColors.textBody,
                    height: 1.38,
                  ),
                ),
                const SizedBox(height: 8),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'fefe prescod',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: FloColors.textMuted,
                    ),
                  ),
                ),
                const SizedBox(height: 28),

                // Free trial toggle bar
                GestureDetector(
                  onTap: () => setState(() => _trialEnabled = !_trialEnabled),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFEBF5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Not sure yet? Start a free trial',
                            style: TextStyle(
                              fontSize: 14,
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
                              ? FloColors.primaryPink
                              : FloColors.radioBorder,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                _PlanCard(
                  title: 'Yearly Plan',
                  subtitle: '12 mo • \$59.99',
                  price: '\$5 / mo',
                  badge: 'MOST POPULAR',
                  selected: _selectedPlan == 0,
                  onTap: () => setState(() => _selectedPlan = 0),
                ),
                const SizedBox(height: 10),
                _PlanCard(
                  title: 'Flo Family plan',
                  subtitle: '1-6 MEMBERS\n12 mo • \$79.99',
                  price: '\$6.67 / mo',
                  selected: _selectedPlan == 1,
                  onTap: () => setState(() => _selectedPlan = 1),
                ),
                const SizedBox(height: 22),

                FloPrimaryButton(
                  label: _trialEnabled ? 'Start 14-Day Free Trial' : 'Continue',
                  enabled: true,
                  width: double.infinity,
                  height: 52,
                  onPressed: widget.onContinue,
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: _showAllPlansSheet,
                  child: const Text(
                    'View all plans and trials',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: FloColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Subscribe in the App Store',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: FloColors.textMuted,
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: widget.onLimitedAccess,
                  child: const Text.rich(
                    TextSpan(
                      style: TextStyle(
                        fontSize: 11.5,
                        color: FloColors.textMuted,
                        height: 1.4,
                      ),
                      children: [
                        TextSpan(text: 'Cancel your plan anytime or '),
                        TextSpan(
                          text: 'choose limited access without\nfull Flo benefits.',
                          style: TextStyle(
                            color: FloColors.primaryPink,
                            decoration: TextDecoration.underline,
                            decorationColor: FloColors.primaryPink,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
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

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.selected,
    required this.onTap,
    this.badge,
  });

  final String title;
  final String subtitle;
  final String price;
  final bool selected;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFFF3F7) : FloColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? FloColors.primaryPink : const Color(0xFFDCDCE0),
            width: selected ? 1.8 : 1.0,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (badge != null)
              Container(
                color: selected ? FloColors.primaryPink : const Color(0xFFD6D6DC),
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  badge!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                    color: Colors.white,
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: subtitle.isEmpty ? 14 : 16,
                            fontWeight: FontWeight.w700,
                            color: FloColors.textPrimary,
                          ),
                        ),
                        if (subtitle.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitle,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: FloColors.textMuted,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: FloColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    selected
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    size: 20,
                    color: selected
                        ? FloColors.primaryPink
                        : FloColors.radioBorder,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
