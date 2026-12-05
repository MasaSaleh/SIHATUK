import 'package:flutter/painting.dart';

/// Raw SIHATUK color values (Mobile Design System v1.0 + Interaction v1.1).
/// Widgets should read colors through `context.colors`, not from here.
abstract final class AppPalette {
  // Light · Foundation – surfaces
  static const Color lightPage = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceSecondary = Color(0xFFF7F9F8);
  static const Color lightControlSurface = Color(0xFFFFFFFF);
  // Light · Foundation – text
  static const Color lightTextPrimary = Color(0xFF172B29);
  static const Color lightTextSecondary = Color(0xFF657572);
  static const Color lightTextMuted = Color(0xFF81908B);
  // Light · Foundation – brand
  static const Color lightPrimary = Color(0xFF00605A);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightAccentSoft = Color(0xFFEAF5F2);
  // Light · Foundation – lines & links
  static const Color lightBorder = Color(0xFFDCE7E3);
  static const Color lightDivider = Color(0xFFE8EEEB);
  static const Color lightLink = Color(0xFF00605A);
  // Light · Foundation – floating dock
  static const Color lightDockCapsule = Color(0xFFFFFFFF);
  static const Color lightDockInactiveIcon = Color(0xFF657572);
  static const Color lightDockActiveBg = Color(0xFFEAF5F2);
  static const Color lightDockActiveIcon = Color(0xFF00605A);
  static const Color lightDockPlusBg = Color(0xFF00605A);
  static const Color lightDockPlusIcon = Color(0xFFFFFFFF);
  // Light · Status – success
  static const Color lightSuccess = Color(0xFF167347);
  static const Color lightSuccessBg = Color(0xFFEAF7EF);
  static const Color lightSuccessBorder = Color(0xFFB7E2CA);
  // Light · Status – error
  static const Color lightError = Color(0xFFB42318);
  static const Color lightErrorBg = Color(0xFFFFF1F0);
  static const Color lightErrorBorder = Color(0xFFF3C5C0);
  // Light · Status – warning
  static const Color lightWarning = Color(0xFF946200);
  static const Color lightWarningBg = Color(0xFFFFF6DF);
  static const Color lightWarningBorder = Color(0xFFE9D59C);
  // Light · Status – info
  static const Color lightInfo = Color(0xFF175CD3);
  static const Color lightInfoBg = Color(0xFFEFF6FF);
  static const Color lightInfoBorder = Color(0xFFBFD5FA);
  // Light · Interaction – primary button
  static const Color lightPrimaryHover = Color(0xFF004F4A);
  static const Color lightPrimaryPressed = Color(0xFF003E3A);
  static const Color lightPrimaryFocus = Color(0xFF00605A);
  static const Color lightPrimaryDisabledBg = Color(0xFFDCE7E3);
  static const Color lightPrimaryDisabledText = Color(0xFF81908B);
  // Light · Interaction – secondary / ghost
  static const Color lightSecondaryText = Color(0xFF657572);
  static const Color lightSecondaryHoverBg = Color(0xFFF7F9F8);
  static const Color lightSecondaryPressedBg = Color(0xFFEAF5F2);
  static const Color lightSecondaryFocusRing = Color(0xFF00605A);
  // Light · Interaction – input
  static const Color lightInputBorderDefault = Color(0xFFDCE7E3);
  static const Color lightInputBorderHover = Color(0xFF81908B);
  static const Color lightInputBorderFocus = Color(0xFF00605A);
  static const Color lightInputBorderError = Color(0xFFB42318);
  static const Color lightInputSurfaceFocus = Color(0xFFFFFFFF);
  // Light · Interaction – focus ring
  static const Color lightFocusRing = Color(0xFF00605A);
  static const Color lightFocusRingSoft = Color(0x2E00605A);

  // Dark · Foundation – surfaces
  static const Color darkPage = Color(0xFF111615);
  static const Color darkSurface = Color(0xFF171E1D);
  static const Color darkSurfaceSecondary = Color(0xFF1D2624);
  static const Color darkControlSurface = Color(0xFF202B28);
  // Dark · Foundation – text
  static const Color darkTextPrimary = Color(0xFFE6ECEA);
  static const Color darkTextSecondary = Color(0xFFA9B6B2);
  static const Color darkTextMuted = Color(0xFF8E9E99);
  // Dark · Foundation – brand
  static const Color darkPrimary = Color(0xFF6F938C);
  static const Color darkOnPrimary = Color(0xFF111615);
  static const Color darkAccentSoft = Color(0xFF263532);
  // Dark · Foundation – lines & links
  static const Color darkBorder = Color(0xFF2A3532);
  static const Color darkDivider = Color(0xFF2A3532);
  static const Color darkLink = Color(0xFFA9C7C0);
  // Dark · Foundation – floating dock
  static const Color darkDockCapsule = Color(0xFF1D2624);
  static const Color darkDockInactiveIcon = Color(0xFFA9B6B2);
  static const Color darkDockActiveBg = Color(0xFF263532);
  static const Color darkDockActiveIcon = Color(0xFFA9C7C0);
  static const Color darkDockPlusBg = Color(0xFF6F938C);
  static const Color darkDockPlusIcon = Color(0xFF111615);
  // Dark · Status – success
  static const Color darkSuccess = Color(0xFF69C99A);
  static const Color darkSuccessBg = Color(0xFF1C3228);
  static const Color darkSuccessBorder = Color(0xFF365B48);
  // Dark · Status – error
  static const Color darkError = Color(0xFFFF8A80);
  static const Color darkErrorBg = Color(0xFF3A2425);
  static const Color darkErrorBorder = Color(0xFF72403E);
  // Dark · Status – warning
  static const Color darkWarning = Color(0xFFF2C46D);
  static const Color darkWarningBg = Color(0xFF382F1D);
  static const Color darkWarningBorder = Color(0xFF6B5631);
  // Dark · Status – info
  static const Color darkInfo = Color(0xFF8FB9FF);
  static const Color darkInfoBg = Color(0xFF202E42);
  static const Color darkInfoBorder = Color(0xFF3B5577);
  // Dark · Interaction – primary button
  static const Color darkPrimaryHover = Color(0xFF82A69E);
  static const Color darkPrimaryPressed = Color(0xFF587B74);
  static const Color darkPrimaryFocus = Color(0xFF6F938C);
  static const Color darkPrimaryDisabledBg = Color(0xFF2A3532);
  static const Color darkPrimaryDisabledText = Color(0xFF8E9E99);
  // Dark · Interaction – secondary / ghost
  static const Color darkSecondaryText = Color(0xFFA9B6B2);
  static const Color darkSecondaryHoverBg = Color(0xFF1D2624);
  static const Color darkSecondaryPressedBg = Color(0xFF263532);
  static const Color darkSecondaryFocusRing = Color(0xFFA9C7C0);
  // Dark · Interaction – input
  static const Color darkInputBorderDefault = Color(0xFF2A3532);
  static const Color darkInputBorderHover = Color(0xFF6F938C);
  static const Color darkInputBorderFocus = Color(0xFFA9C7C0);
  static const Color darkInputBorderError = Color(0xFFFF8A80);
  static const Color darkInputSurfaceFocus = Color(0xFF202B28);
  // Dark · Interaction – focus ring
  static const Color darkFocusRing = Color(0xFFA9C7C0);
  static const Color darkFocusRingSoft = Color(0x47A9C7C0);

  // Text/icon color on top of a filled error surface (derived, not in the PDF).
  static const Color lightOnError = Color(0xFFFFFFFF);
  static const Color darkOnError = Color(0xFF111615);
}
