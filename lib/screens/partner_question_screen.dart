import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Image B, Screen 3:
/// "Are you using Flo for yourself?" with two soft gray option cards:
/// "Yes" and "No, I have a partner code".
class PartnerQuestionScreen extends StatelessWidget {
  const PartnerQuestionScreen({
    super.key,
    required this.onSelectSelf,
    required this.onPartnerCodeSubmitted,
  });

  final VoidCallback onSelectSelf;
  final ValueChanged<String> onPartnerCodeSubmitted;

  void _showPartnerCodeSheet(BuildContext context) {
    final controller = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: FloColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final hasCode = controller.text.trim().isNotEmpty;
            return Padding(
              padding: EdgeInsets.fromLTRB(
                24,
                20,
                24,
                MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCDCE0),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Enter partner code',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: FloColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ask your partner to share their Flo for Partners code.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: FloColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: FloColors.inputFill,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: TextField(
                      controller: controller,
                      textAlign: TextAlign.center,
                      textCapitalization: TextCapitalization.characters,
                      onChanged: (_) => setSheetState(() {}),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        color: FloColors.textPrimary,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'ABC-123',
                        hintStyle: TextStyle(color: FloColors.skipGray),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  FloPrimaryButton(
                    label: 'Continue',
                    enabled: hasCode,
                    onPressed: () {
                      final code = controller.text.trim();
                      Navigator.of(sheetContext).pop();
                      onPartnerCodeSubmitted(code);
                    },
                  ),
                ],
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
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 96, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Are you using Flo for yourself?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 21.5,
                    fontWeight: FontWeight.w800,
                    color: FloColors.textPrimary,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 28),
                _GrayChoiceCard(
                  label: 'Yes',
                  onTap: onSelectSelf,
                ),
                const SizedBox(height: 12),
                _GrayChoiceCard(
                  label: 'No, I have a partner code',
                  onTap: () => _showPartnerCodeSheet(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GrayChoiceCard extends StatelessWidget {
  const _GrayChoiceCard({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FloColors.inputFill,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w500,
              color: FloColors.textBody,
            ),
          ),
        ),
      ),
    );
  }
}
