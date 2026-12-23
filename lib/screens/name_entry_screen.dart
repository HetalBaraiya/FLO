import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Image 1, Screen 4:
/// "Let's get to know each other!" / "What would you like Flo to call you?"
/// with top-right "Skip", soft gray rounded text box, and bottom "Continue".
class NameEntryScreen extends StatefulWidget {
  const NameEntryScreen({
    super.key,
    required this.onContinue,
    required this.onSkip,
    this.onBack,
  });

  final ValueChanged<String> onContinue;
  final VoidCallback onSkip;
  final VoidCallback? onBack;

  @override
  State<NameEntryScreen> createState() => _NameEntryScreenState();
}

class _NameEntryScreenState extends State<NameEntryScreen> {
  final TextEditingController _controller = TextEditingController();

  bool get _hasText => _controller.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() => setState(() {});

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_hasText) return;
    widget.onContinue(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: FloColors.white,
          body: SafeArea(
            child: Column(
              children: [
                // Top bar: subtle back arrow + Skip
                Padding(
                  padding: const EdgeInsets.only(top: 6, left: 6, right: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (widget.onBack != null)
                        IconButton(
                          onPressed: widget.onBack,
                          icon: const Icon(
                            Icons.chevron_left_rounded,
                            size: 28,
                            color: FloColors.textPrimary,
                          ),
                        )
                      else
                        const SizedBox(width: 48),
                      TextButton(
                        onPressed: widget.onSkip,
                        style: TextButton.styleFrom(
                          foregroundColor: FloColors.skipGray,
                          minimumSize: const Size(56, 40),
                        ),
                        child: const Text(
                          'Skip',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: FloColors.skipGray,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Centered prompt + rounded gray input field
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Let's get to know each other!",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w400,
                            color: FloColors.textBody,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'What would you like Flo to call\nyou?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22.5,
                            fontWeight: FontWeight.w800,
                            color: FloColors.textPrimary,
                            letterSpacing: -0.45,
                            height: 1.24,
                          ),
                        ),
                        const SizedBox(height: 36),
                        Container(
                          height: 54,
                          decoration: BoxDecoration(
                            color: FloColors.inputFill,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: TextField(
                            controller: _controller,
                            textAlign: TextAlign.center,
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => _submit(),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: FloColors.textPrimary,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 18),
                              isCollapsed: true,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),

                // Bottom Continue pill button
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  child: FloPrimaryButton(
                    label: 'Continue',
                    enabled: _hasText,
                    onPressed: _submit,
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
