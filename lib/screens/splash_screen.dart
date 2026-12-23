import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/flo_feather_logo.dart';

/// Matches Image 2, Screen 2:
/// Vibrant Flo pink splash screen with centered white feather and cursive "Flo".
class FloSplashScreen extends StatelessWidget {
  const FloSplashScreen({
    super.key,
    required this.onTapNext,
  });

  final VoidCallback onTapNext;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTapNext,
        child: Scaffold(
          backgroundColor: FloColors.primaryPink,
          body: const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FloFeatherMark(
                  size: 162,
                  color: Colors.white,
                ),
                SizedBox(height: 16),
                FloWordmark(
                  width: 118,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
