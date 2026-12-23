import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/flo_theme.dart';
import '../widgets/floral_background.dart';

/// Matches Image 2, Screens 1 & 4:
/// "#1 female OB-GYN-recommended app for period and cycle tracking"
/// surrounded by soft botanical flowers.
class ObGynIntroScreen extends StatelessWidget {
  const ObGynIntroScreen({
    super.key,
    required this.onTapNext,
  });

  final VoidCallback onTapNext;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTapNext,
        child: const Scaffold(
          backgroundColor: FloColors.floralBackground,
          body: FloralBackground(
            child: SafeArea(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // "#1 female" baseline-aligned hero row
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '#',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: FloColors.textPrimary,
                              height: 1.0,
                            ),
                          ),
                          SizedBox(width: 2),
                          Text(
                            '1',
                            style: TextStyle(
                              fontSize: 82,
                              fontWeight: FontWeight.w900,
                              color: FloColors.textPrimary,
                              height: 0.92,
                              letterSpacing: -3.0,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'female',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: FloColors.textPrimary,
                              letterSpacing: -0.6,
                              height: 1.0,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6),
                      Text(
                        'OB-GYN-recommended',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: FloColors.textPrimary,
                          letterSpacing: -0.4,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'app for period and cycle tracking',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: FloColors.textPrimary,
                          letterSpacing: -0.2,
                          height: 1.25,
                        ),
                      ),
                      SizedBox(height: 18),
                      Text(
                        'Based on a survey of 225 US OB-GYNs who recommend\n'
                        'apps for period and cycle tracking, DRG, 2021',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w400,
                          color: FloColors.textMuted,
                          height: 1.4,
                        ),
                      ),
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
