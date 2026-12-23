import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/floral_background.dart';

/// Matches Image 2, Screen 3:
/// Off-white floral canvas with large centered gray "Hello,".
/// Also reused at the end of onboarding to greet the user by name.
class HelloIntroScreen extends StatelessWidget {
  const HelloIntroScreen({
    super.key,
    required this.onTapNext,
    this.userName,
  });

  final VoidCallback onTapNext;
  final String? userName;

  @override
  Widget build(BuildContext context) {
    final hasName = userName != null && userName!.trim().isNotEmpty;
    final greeting = hasName ? 'Hello, ${userName!.trim()}!' : 'Hello,';

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTapNext,
        child: Scaffold(
          backgroundColor: FloColors.floralBackground,
          body: FloralBackground(
            child: SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        greeting,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: hasName ? 34 : 38,
                          fontWeight: FontWeight.w700,
                          color: hasName
                              ? FloColors.textPrimary
                              : FloColors.helloGray,
                          letterSpacing: -0.6,
                          height: 1.15,
                        ),
                      ),
                      if (hasName) ...[
                        const SizedBox(height: 16),
                        Text(
                          'Tap anywhere to restart onboarding',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: FloColors.textMuted.withOpacity(0.85),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
