import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';

/// Matches Image B, Screen 2:
/// Pure white background with centered pink Flo feather mark and
/// "Nice to meet you, <Name>!".
class NiceToMeetYouScreen extends StatelessWidget {
  const NiceToMeetYouScreen({
    super.key,
    required this.userName,
    required this.onTapNext,
  });

  final String userName;
  final VoidCallback onTapNext;

  @override
  Widget build(BuildContext context) {
    final displayName = userName.trim().isEmpty ? 'friend' : userName.trim();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTapNext,
        child: Scaffold(
          backgroundColor: FloColors.white,
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const FloFeatherMark(
                      size: 62,
                      color: FloColors.primaryPink,
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Nice to meet you,\n$displayName!',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: FloColors.textPrimary,
                        letterSpacing: -0.5,
                        height: 1.24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
