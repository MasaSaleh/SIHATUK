import 'package:flutter/material.dart';

/// SIHATUK Mobile Design System v1.0 — section 03.
///
/// Fonts: IBM Plex Sans (English) and IBM Plex Sans Arabic (Arabic),
/// weights 400 / 500 / 600 / 700. The font files ship with this package
/// (assets/fonts, declared in its pubspec.yaml), so an app that depends on
/// `sihatuk_theme` needs no font setup of its own.
abstract final class AppTypography {
  /// Fonts bundled in a dependency are registered as `packages/<name>/<family>`.
  static const String _pkg = 'packages/sihatuk_theme';
  static const String fontFamily = '$_pkg/IBM Plex Sans';
  static const String fontFamilyArabic = '$_pkg/IBM Plex Sans Arabic';

  static TextStyle _s(double size, double lineHeight, FontWeight weight) =>
      TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: const [fontFamilyArabic],
        fontSize: size,
        height: lineHeight / size,
        fontWeight: weight,
        leadingDistribution: TextLeadingDistribution.even,
      );

  /// Page headline — 22/28, 600.
  static final TextStyle pageHeadline = _s(22, 28, FontWeight.w600);

  /// Section / header title — 16/24, 600.
  static final TextStyle sectionTitle = _s(16, 24, FontWeight.w600);

  /// Body large — 16/24, 400.
  static final TextStyle bodyLarge = _s(16, 24, FontWeight.w400);

  /// Body default — 14/21, 400.
  static final TextStyle body = _s(14, 21, FontWeight.w400);

  /// Field label — 14/20, 500.
  static final TextStyle fieldLabel = _s(14, 20, FontWeight.w500);

  /// Supporting body — 13/19, 400.
  static final TextStyle supporting = _s(13, 19, FontWeight.w400);

  /// Caption / validation — 12/18, 400 (use w500 for validation).
  static final TextStyle caption = _s(12, 18, FontWeight.w400);

  /// Stepper label — 12/16, 500.
  static final TextStyle stepper = _s(12, 16, FontWeight.w500);

  /// Button label — 16/24, 600.
  static final TextStyle button = _s(16, 24, FontWeight.w600);

  /// Maps the SIHATUK roles onto Material's [TextTheme].
  static TextTheme textTheme(Color primary, Color secondary) => TextTheme(
        headlineSmall: pageHeadline.copyWith(color: primary),
        titleMedium: sectionTitle.copyWith(color: primary),
        bodyLarge: bodyLarge.copyWith(color: primary),
        bodyMedium: body.copyWith(color: primary),
        bodySmall: supporting.copyWith(color: secondary),
        labelLarge: fieldLabel.copyWith(color: primary),
        labelMedium: stepper.copyWith(color: secondary),
        labelSmall: caption.copyWith(color: secondary),
      );
}
