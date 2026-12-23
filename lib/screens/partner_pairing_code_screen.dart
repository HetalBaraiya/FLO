import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Batch 5 Image 2, Screen 2:
/// Gradient "Flo for Partners", "Share your pairing code", "ZRKMC6" code box,
/// pink "Send pairing code" pill button, and privacy footnote.
class PartnerPairingCodeScreen extends StatelessWidget {
  const PartnerPairingCodeScreen({
    super.key,
    required this.onSend,
    required this.onSkip,
    this.pairingCode = 'ZRKMC6',
  });

  final VoidCallback onSend;
  final VoidCallback onSkip;
  final String pairingCode;

  void _copyCode(BuildContext context) {
    Clipboard.setData(ClipboardData(text: pairingCode));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Pairing code $pairingCode copied'),
        duration: const Duration(seconds: 2),
      ),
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
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: onSkip,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: FloColors.textMuted,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [
                      Color(0xFFDF5C84),
                      Color(0xFFA048A4),
                      Color(0xFF6B65C7),
                    ],
                  ).createShader(bounds),
                  child: const Text(
                    'Flo for Partners',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Share your pairing code',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: FloColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Your partner will receive a link to download the\n'
                  "Flo app. He'll then use the code to pair your\n"
                  'profiles.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.8,
                    color: FloColors.textMuted,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 28),
                GestureDetector(
                  onTap: () => _copyCode(context),
                  child: Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      color: FloColors.inputFill,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      pairingCode,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: FloColors.textPrimary,
                        letterSpacing: 1.8,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                FloPrimaryButton(
                  label: 'Send pairing code',
                  enabled: true,
                  width: 196,
                  height: 48,
                  onPressed: onSend,
                ),
                const SizedBox(height: 18),
                const Text(
                  'Your personal data is important. Only share it with a\n'
                  'trusted, responsible partner.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: FloColors.textMuted,
                    height: 1.4,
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
