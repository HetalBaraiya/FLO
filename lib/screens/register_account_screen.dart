import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';
import '../widgets/flo_primary_button.dart';

/// Matches Batch 6 Image 1 Screen 4 & Image 2 Screens 1-3:
/// "auth.flo.health" in-app browser header, "Register an account",
/// Step 1: Google/Apple/Email input
/// Step 2: Password input with Edit, eye toggle & 4 live green checkmark rules.
class RegisterAccountScreen extends StatefulWidget {
  const RegisterAccountScreen({
    super.key,
    required this.onRegistered,
    required this.onClose,
  });

  final ValueChanged<String> onRegistered;
  final VoidCallback onClose;

  @override
  State<RegisterAccountScreen> createState() => _RegisterAccountScreenState();
}

class _RegisterAccountScreenState extends State<RegisterAccountScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _onPasswordStep = false;
  bool _obscurePassword = true;

  bool get _hasEmail => _emailController.text.trim().contains('@');

  String get _password => _passwordController.text;
  bool get _hasMinLen => _password.length >= 8;
  bool get _hasLower => RegExp(r'[a-z]').hasMatch(_password);
  bool get _hasUpper => RegExp(r'[A-Z]').hasMatch(_password);
  bool get _hasDigit => RegExp(r'[0-9]').hasMatch(_password);
  bool get _passwordValid =>
      _hasMinLen && _hasLower && _hasUpper && _hasDigit;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(() => setState(() {}));
    _passwordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FloColors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Simulated auth.flo.health browser top bar
              Container(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                decoration: const BoxDecoration(
                  color: Color(0xFFF6F6F8),
                  border: Border(
                    bottom: BorderSide(color: Color(0xFFE5E5EA)),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: widget.onClose,
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                        minimumSize: const Size(38, 38),
                      ),
                      icon: const Icon(
                        Icons.close_rounded,
                        size: 20,
                        color: FloColors.textPrimary,
                      ),
                    ),
                    const Text(
                      'auth.flo.health',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: FloColors.textPrimary,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                        minimumSize: const Size(38, 38),
                      ),
                      icon: const Icon(
                        Icons.menu_rounded,
                        size: 20,
                        color: FloColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 26, 22, 24),
                  child: Column(
                    children: [
                      const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FloWordmark(width: 54, color: FloColors.primaryPink),
                          SizedBox(width: 3),
                          FloFeatherMark(
                            size: 28,
                            color: FloColors.primaryPink,
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Register an account',
                        style: TextStyle(
                          fontSize: 22.5,
                          fontWeight: FontWeight.w800,
                          color: FloColors.textPrimary,
                          letterSpacing: -0.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontSize: 13.5,
                            color: FloColors.textBody,
                          ),
                          children: [
                            TextSpan(text: 'Already have a Flo account? '),
                            TextSpan(
                              text: 'Log in.',
                              style: TextStyle(color: FloColors.primaryPink),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      if (!_onPasswordStep) ...[
                        // Social auth buttons
                        _SocialButton(
                          icon: const Text(
                            'G',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF4285F4),
                            ),
                          ),
                          label: 'Continue with Google',
                          onTap: () => widget.onRegistered('google-user'),
                        ),
                        const SizedBox(height: 12),
                        _SocialButton(
                          icon: const Icon(
                            Icons.apple_rounded,
                            size: 22,
                            color: FloColors.textPrimary,
                          ),
                          label: 'Continue with Apple',
                          onTap: () => widget.onRegistered('apple-user'),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'or',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: FloColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Container(
                          height: 52,
                          decoration: BoxDecoration(
                            color: FloColors.inputFill,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: TextField(
                            key: const ValueKey('email-field'),
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(
                              fontSize: 15,
                              color: FloColors.textPrimary,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Email address',
                              hintStyle: TextStyle(color: FloColors.textMuted),
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        FloPrimaryButton(
                          label: 'Continue',
                          enabled: _hasEmail,
                          width: double.infinity,
                          height: 50,
                          onPressed: () =>
                              setState(() => _onPasswordStep = true),
                        ),
                      ] else ...[
                        // Saved email box with Edit button
                        Container(
                          height: 52,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: FloColors.inputFill,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _emailController.text.trim(),
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14.5,
                                    color: FloColors.textBody,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () =>
                                    setState(() => _onPasswordStep = false),
                                child: const Text(
                                  'Edit',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: FloColors.primaryPink,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Password field with visibility eye toggle
                        Container(
                          height: 52,
                          decoration: BoxDecoration(
                            color: FloColors.inputFill,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: TextField(
                            key: const ValueKey('password-field'),
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            style: const TextStyle(
                              fontSize: 15,
                              color: FloColors.textPrimary,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Password',
                              hintStyle:
                                  const TextStyle(color: FloColors.textMuted),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              suffixIcon: IconButton(
                                onPressed: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_rounded
                                      : Icons.visibility_off_rounded,
                                  size: 20,
                                  color: FloColors.textBody,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Choose a password with:',
                            style: TextStyle(
                              fontSize: 13.5,
                              color: FloColors.textMuted,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        _RuleRow('At least 8 characters', _hasMinLen),
                        _RuleRow('A lowercase letter (a–z)', _hasLower),
                        _RuleRow('An uppercase letter (A–Z)', _hasUpper),
                        _RuleRow('A number (0–9)', _hasDigit),
                        const SizedBox(height: 22),
                        FloPrimaryButton(
                          label: 'Continue',
                          enabled: _passwordValid,
                          width: double.infinity,
                          height: 50,
                          onPressed: () => widget
                              .onRegistered(_emailController.text.trim()),
                        ),
                      ],
                    ],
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

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Widget icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: TextButton.icon(
        onPressed: onTap,
        icon: icon,
        label: Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: FloColors.textPrimary,
          ),
        ),
        style: TextButton.styleFrom(
          backgroundColor: FloColors.inputFill,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
    );
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow(this.label, this.met);

  final String label;
  final bool met;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          Icon(
            met ? Icons.check_rounded : Icons.circle,
            size: met ? 16 : 5,
            color: met ? const Color(0xFF3E9C4B) : FloColors.textMuted,
          ),
          SizedBox(width: met ? 8 : 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13.5,
                color: met ? FloColors.textBody : FloColors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
