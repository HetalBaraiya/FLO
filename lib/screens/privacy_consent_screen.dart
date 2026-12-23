import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_primary_button.dart';
import '../widgets/privacy_shield_illustration.dart';

/// Faithfully implements all 3 Privacy screens from Image 1:
/// - State 1: "Privacy first" with unchecked circular checkboxes (scrollable)
/// - State 2: Scrolled view revealing the withdrawal footnote above "Accept all"
/// - State 3: "Your body. Your data" once all consents are accepted, showing
///   solid pink checkmarks, hiding "Accept all", enabling "Next", and revealing
///   the "Flo" wordmark on the shield illustration.
class PrivacyConsentScreen extends StatefulWidget {
  const PrivacyConsentScreen({
    super.key,
    required this.onNext,
    this.initialAccepted = false,
  });

  final VoidCallback onNext;

  /// Optional override to open directly in the "Your body. Your data" state.
  final bool initialAccepted;

  @override
  State<PrivacyConsentScreen> createState() => _PrivacyConsentScreenState();
}

class _PrivacyConsentScreenState extends State<PrivacyConsentScreen> {
  late bool _healthDataAccepted;
  late bool _policyTermsAccepted;
  late bool _trackingAccepted;

  late final TapGestureRecognizer _privacyPolicyTap1;
  late final TapGestureRecognizer _privacyPolicyTap2;
  late final TapGestureRecognizer _termsTap;
  late final TapGestureRecognizer _privacyPolicyTap3;

  final ScrollController _scrollController = ScrollController();

  bool get _allAccepted =>
      _healthDataAccepted && _policyTermsAccepted && _trackingAccepted;

  @override
  void initState() {
    super.initState();
    _healthDataAccepted = widget.initialAccepted;
    _policyTermsAccepted = widget.initialAccepted;
    _trackingAccepted = widget.initialAccepted;

    _privacyPolicyTap1 = TapGestureRecognizer()
      ..onTap = () => _showDocumentSheet(
            title: 'Privacy Policy',
            body: 'Your personal health data is encrypted and processed solely '
                'to power period, cycle, and pregnancy tracking features in Flo. '
                'You stay in full control and can withdraw consent or delete '
                'your data anytime inside the app settings.',
          );
    _privacyPolicyTap2 = TapGestureRecognizer()
      ..onTap = () => _showDocumentSheet(
            title: 'Privacy Policy',
            body: 'Flo never sells your health data. We use strict security '
                'practices to keep your reproductive health logs private.',
          );
    _termsTap = TapGestureRecognizer()
      ..onTap = () => _showDocumentSheet(
            title: 'Terms of Use',
            body: 'By using Flo, you agree to our standard terms for personal, '
                'non-commercial wellness tracking. Flo provides informational '
                'insights and does not replace professional medical advice.',
          );
    _privacyPolicyTap3 = TapGestureRecognizer()
      ..onTap = () => _showDocumentSheet(
            title: 'Advertising & Analytics',
            body: 'With your optional permission, technical identifiers and '
                'age-group info help measure and improve Flo campaigns. '
                'Sensitive health logs are never shared with ad partners.',
          );
  }

  @override
  void dispose() {
    _privacyPolicyTap1.dispose();
    _privacyPolicyTap2.dispose();
    _termsTap.dispose();
    _privacyPolicyTap3.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _acceptAll() {
    setState(() {
      _healthDataAccepted = true;
      _policyTermsAccepted = true;
      _trackingAccepted = true;
    });
  }

  void _showDocumentSheet({
    required String title,
    required String body,
  }) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: FloColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCDCE0),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: FloColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  body,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: FloColors.textBody,
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: FloPrimaryButton(
                    label: 'Close',
                    enabled: true,
                    width: 140,
                    height: 46,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final allAccepted = _allAccepted;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Scrollable main content
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 260),
                        child: PrivacyShieldIllustration(
                          key: ValueKey<bool>(allAccepted),
                          width: 248,
                          showWordmarkOnShield: allAccepted,
                        ),
                      ),
                      const SizedBox(height: 12),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 240),
                        child: Column(
                          key: ValueKey<String>(
                            allAccepted ? 'accepted-header' : 'initial-header',
                          ),
                          children: [
                            Text(
                              allAccepted
                                  ? 'Your body. Your data'
                                  : 'Privacy first',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: FloColors.textPrimary,
                                letterSpacing: -0.4,
                              ),
                            ),
                            if (allAccepted) ...[
                              const SizedBox(height: 10),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text(
                                  'Your health data will never be shared with any '
                                  'company but Flo, and you can delete it at any '
                                  'time.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    color: FloColors.textBody,
                                    height: 1.38,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(height: allAccepted ? 22 : 24),

                      // Consent item 1
                      _ConsentTile(
                        checked: _healthDataAccepted,
                        onTap: () => setState(
                          () => _healthDataAccepted = !_healthDataAccepted,
                        ),
                        textSpan: TextSpan(
                          style: const TextStyle(
                            fontSize: 14.5,
                            color: FloColors.textBody,
                            height: 1.42,
                          ),
                          children: [
                            const TextSpan(
                              text: 'I agree to processing of my personal '
                                  'health data for providing me Flo app '
                                  'functions.\nSee more in ',
                            ),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: const TextStyle(color: FloColors.linkPink),
                              recognizer: _privacyPolicyTap1,
                            ),
                            const TextSpan(text: '.'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Consent item 2
                      _ConsentTile(
                        checked: _policyTermsAccepted,
                        onTap: () => setState(
                          () => _policyTermsAccepted = !_policyTermsAccepted,
                        ),
                        textSpan: TextSpan(
                          style: const TextStyle(
                            fontSize: 14.5,
                            color: FloColors.textBody,
                            height: 1.42,
                          ),
                          children: [
                            const TextSpan(text: 'I agree to the '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: const TextStyle(color: FloColors.linkPink),
                              recognizer: _privacyPolicyTap2,
                            ),
                            const TextSpan(text: ' and '),
                            TextSpan(
                              text: 'Terms of Use',
                              style: const TextStyle(color: FloColors.linkPink),
                              recognizer: _termsTap,
                            ),
                            const TextSpan(text: '.'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Consent item 3
                      _ConsentTile(
                        checked: _trackingAccepted,
                        onTap: () => setState(
                          () => _trackingAccepted = !_trackingAccepted,
                        ),
                        textSpan: TextSpan(
                          style: const TextStyle(
                            fontSize: 14.5,
                            color: FloColors.textBody,
                            height: 1.42,
                          ),
                          children: [
                            const TextSpan(
                              text: 'I agree to allow Flo to track my app '
                                  'activity. I understand that AppsFlyer, '
                                  'Firebase and their integrated partners may '
                                  'receive information such as my age-group, '
                                  'subscription status, app launch activity, '
                                  'and technical identifiers, as described in '
                                  'the ',
                            ),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: const TextStyle(color: FloColors.linkPink),
                              recognizer: _privacyPolicyTap3,
                            ),
                            const TextSpan(
                              text: '. This helps Flo improve its advertising '
                                  'campaigns.*',
                            ),
                          ],
                        ),
                      ),

                      // Footnote revealed cleanly in the scrolled "Privacy first" view
                      if (!allAccepted) ...[
                        const SizedBox(height: 18),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            '*You can withdraw your consent anytime inside the '
                            'app settings.',
                            style: TextStyle(
                              fontSize: 11.2,
                              color: FloColors.textMuted,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // Bottom action footer
              Container(
                color: FloColors.white,
                padding: const EdgeInsets.fromLTRB(24, 6, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (!allAccepted) ...[
                      TextButton(
                        onPressed: _acceptAll,
                        style: TextButton.styleFrom(
                          foregroundColor: FloColors.primaryPink,
                          minimumSize: const Size(120, 36),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'Accept all',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            color: FloColors.linkPink,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ] else
                      const SizedBox(height: 14),
                    FloPrimaryButton(
                      label: 'Next',
                      enabled: allAccepted,
                      onPressed: widget.onNext,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ConsentTile extends StatelessWidget {
  const _ConsentTile({
    required this.checked,
    required this.onTap,
    required this.textSpan,
  });

  final bool checked;
  final VoidCallback onTap;
  final TextSpan textSpan;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.only(top: 3, right: 14, bottom: 8),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: checked ? FloColors.primaryPink : Colors.transparent,
                border: Border.all(
                  color:
                      checked ? FloColors.primaryPink : FloColors.radioBorder,
                  width: 1.5,
                ),
              ),
              child: checked
                  ? const Icon(
                      Icons.check_rounded,
                      size: 14,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
        ),
        Expanded(
          child: Text.rich(
            textSpan,
            textAlign: TextAlign.left,
          ),
        ),
      ],
    );
  }
}
