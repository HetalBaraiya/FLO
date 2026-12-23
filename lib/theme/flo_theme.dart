import 'package:flutter/material.dart';

/// Design tokens sampled directly from the Flo onboarding screenshots.
class FloColors {
  FloColors._();

  /// Primary Flo pink/magenta (splash screen, active CTA, checked circles).
  static const Color primaryPink = Color(0xFFEE467A);

  /// Slightly brighter shield body pink.
  static const Color shieldPink = Color(0xFFF34F82);

  /// Disabled pill button pink ("Next" / "Continue").
  static const Color disabledPink = Color(0xFFF3C2D1);

  /// Inline link rose-pink ("Privacy Policy", "Terms of Use").
  static const Color linkPink = Color(0xFFD96488);

  /// Floral intro background off-white.
  static const Color floralBackground = Color(0xFFF5F5F7);

  /// Pure white background for privacy and name entry screens.
  static const Color white = Color(0xFFFFFFFF);

  /// Primary black/near-black headline ink.
  static const Color textPrimary = Color(0xFF141414);

  /// Secondary body text color.
  static const Color textBody = Color(0xFF222222);

  /// Muted footnote / disclaimer gray.
  static const Color textMuted = Color(0xFF6B6B70);

  /// Large "Hello," faded gray text.
  static const Color helloGray = Color(0xFFA2A2A6);

  /// Subtle "Skip" button text.
  static const Color skipGray = Color(0xFFD0D0D4);

  /// Unchecked circular radio/checkbox border.
  static const Color radioBorder = Color(0xFF9C9CA3);

  /// Name entry text field fill.
  static const Color inputFill = Color(0xFFECECED);

  // Botanical / floral palette
  static const Color petalHotPink = Color(0xFFF25380);
  static const Color petalPeach = Color(0xFFF6C6AD);
  static const Color petalTaupe = Color(0xFFD6CCCA);
  static const Color petalLilac = Color(0xFFDFD5D8);
  static const Color stemInk = Color(0xFF2B2B2E);

  // Shield gears palette
  static const Color gearDarkBronze = Color(0xFFA26A45);
  static const Color gearWarmTan = Color(0xFFC18560);
  static const Color gearSoftPeach = Color(0xFFE7B69D);
  static const Color gearDustyTaupe = Color(0xFFB5A29E);
  static const Color gearPaleRose = Color(0xFFDCC3BC);

  // Soft pastel backdrops & Flori mascot palette
  static const Color blushBackground = Color(0xFFFCE8EE);
  static const Color skyTop = Color(0xFFF8E0F4);
  static const Color skyBottom = Color(0xFFFDF0F6);
  static const Color skylineTint = Color(0xFFF2DCE6);
  static const Color floriGreenTop = Color(0xFF8BE245);
  static const Color floriGreenBottom = Color(0xFF63C420);
  static const Color floriCapGray = Color(0xFFDCDBE2);
  static const Color expertTeal = Color(0xFF1F9287);
  static const Color cardBorder = Color(0xFFEAEAEF);
  static const Color progressTrack = Color(0xFFE6DCE6);
}

class FloTheme {
  FloTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: FloColors.white,
      colorScheme: ColorScheme.fromSeed(
        seedColor: FloColors.primaryPink,
        primary: FloColors.primaryPink,
        surface: FloColors.white,
        onSurface: FloColors.textPrimary,
      ),
      fontFamily: '.SF Pro Text',
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: FloColors.primaryPink,
        selectionColor: Color(0x40EE467A),
        selectionHandleColor: FloColors.primaryPink,
      ),
    );
  }
}
