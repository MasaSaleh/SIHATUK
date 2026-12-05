import 'package:flutter/material.dart';

import 'app_palette.dart';

/// SIHATUK semantic colors. Access with `context.colors.primary` etc.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.page,
    required this.surface,
    required this.surfaceSecondary,
    required this.controlSurface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.primary,
    required this.onPrimary,
    required this.accentSoft,
    required this.border,
    required this.divider,
    required this.link,
    required this.dockCapsule,
    required this.dockInactiveIcon,
    required this.dockActiveBg,
    required this.dockActiveIcon,
    required this.dockPlusBg,
    required this.dockPlusIcon,
    required this.success,
    required this.successBg,
    required this.successBorder,
    required this.error,
    required this.errorBg,
    required this.errorBorder,
    required this.warning,
    required this.warningBg,
    required this.warningBorder,
    required this.info,
    required this.infoBg,
    required this.infoBorder,
    required this.primaryHover,
    required this.primaryPressed,
    required this.primaryFocus,
    required this.primaryDisabledBg,
    required this.primaryDisabledText,
    required this.secondaryText,
    required this.secondaryHoverBg,
    required this.secondaryPressedBg,
    required this.secondaryFocusRing,
    required this.inputBorderDefault,
    required this.inputBorderHover,
    required this.inputBorderFocus,
    required this.inputBorderError,
    required this.inputSurfaceFocus,
    required this.focusRing,
    required this.focusRingSoft,
  });

  // Foundation – surfaces
  final Color page;
  final Color surface;
  final Color surfaceSecondary;
  final Color controlSurface;
  // Foundation – text
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  // Foundation – brand
  final Color primary;
  final Color onPrimary;
  final Color accentSoft;
  // Foundation – lines & links
  final Color border;
  final Color divider;
  final Color link;
  // Foundation – floating dock
  final Color dockCapsule;
  final Color dockInactiveIcon;
  final Color dockActiveBg;
  final Color dockActiveIcon;
  final Color dockPlusBg;
  final Color dockPlusIcon;
  // Status – success
  final Color success;
  final Color successBg;
  final Color successBorder;
  // Status – error
  final Color error;
  final Color errorBg;
  final Color errorBorder;
  // Status – warning
  final Color warning;
  final Color warningBg;
  final Color warningBorder;
  // Status – info
  final Color info;
  final Color infoBg;
  final Color infoBorder;
  // Interaction – primary button
  final Color primaryHover;
  final Color primaryPressed;
  final Color primaryFocus;
  final Color primaryDisabledBg;
  final Color primaryDisabledText;
  // Interaction – secondary / ghost
  final Color secondaryText;
  final Color secondaryHoverBg;
  final Color secondaryPressedBg;
  final Color secondaryFocusRing;
  // Interaction – input
  final Color inputBorderDefault;
  final Color inputBorderHover;
  final Color inputBorderFocus;
  final Color inputBorderError;
  final Color inputSurfaceFocus;
  // Interaction – focus ring
  final Color focusRing;
  final Color focusRingSoft;

  static const AppColors light = AppColors(
    page: AppPalette.lightPage,
    surface: AppPalette.lightSurface,
    surfaceSecondary: AppPalette.lightSurfaceSecondary,
    controlSurface: AppPalette.lightControlSurface,
    textPrimary: AppPalette.lightTextPrimary,
    textSecondary: AppPalette.lightTextSecondary,
    textMuted: AppPalette.lightTextMuted,
    primary: AppPalette.lightPrimary,
    onPrimary: AppPalette.lightOnPrimary,
    accentSoft: AppPalette.lightAccentSoft,
    border: AppPalette.lightBorder,
    divider: AppPalette.lightDivider,
    link: AppPalette.lightLink,
    dockCapsule: AppPalette.lightDockCapsule,
    dockInactiveIcon: AppPalette.lightDockInactiveIcon,
    dockActiveBg: AppPalette.lightDockActiveBg,
    dockActiveIcon: AppPalette.lightDockActiveIcon,
    dockPlusBg: AppPalette.lightDockPlusBg,
    dockPlusIcon: AppPalette.lightDockPlusIcon,
    success: AppPalette.lightSuccess,
    successBg: AppPalette.lightSuccessBg,
    successBorder: AppPalette.lightSuccessBorder,
    error: AppPalette.lightError,
    errorBg: AppPalette.lightErrorBg,
    errorBorder: AppPalette.lightErrorBorder,
    warning: AppPalette.lightWarning,
    warningBg: AppPalette.lightWarningBg,
    warningBorder: AppPalette.lightWarningBorder,
    info: AppPalette.lightInfo,
    infoBg: AppPalette.lightInfoBg,
    infoBorder: AppPalette.lightInfoBorder,
    primaryHover: AppPalette.lightPrimaryHover,
    primaryPressed: AppPalette.lightPrimaryPressed,
    primaryFocus: AppPalette.lightPrimaryFocus,
    primaryDisabledBg: AppPalette.lightPrimaryDisabledBg,
    primaryDisabledText: AppPalette.lightPrimaryDisabledText,
    secondaryText: AppPalette.lightSecondaryText,
    secondaryHoverBg: AppPalette.lightSecondaryHoverBg,
    secondaryPressedBg: AppPalette.lightSecondaryPressedBg,
    secondaryFocusRing: AppPalette.lightSecondaryFocusRing,
    inputBorderDefault: AppPalette.lightInputBorderDefault,
    inputBorderHover: AppPalette.lightInputBorderHover,
    inputBorderFocus: AppPalette.lightInputBorderFocus,
    inputBorderError: AppPalette.lightInputBorderError,
    inputSurfaceFocus: AppPalette.lightInputSurfaceFocus,
    focusRing: AppPalette.lightFocusRing,
    focusRingSoft: AppPalette.lightFocusRingSoft,
  );

  static const AppColors dark = AppColors(
    page: AppPalette.darkPage,
    surface: AppPalette.darkSurface,
    surfaceSecondary: AppPalette.darkSurfaceSecondary,
    controlSurface: AppPalette.darkControlSurface,
    textPrimary: AppPalette.darkTextPrimary,
    textSecondary: AppPalette.darkTextSecondary,
    textMuted: AppPalette.darkTextMuted,
    primary: AppPalette.darkPrimary,
    onPrimary: AppPalette.darkOnPrimary,
    accentSoft: AppPalette.darkAccentSoft,
    border: AppPalette.darkBorder,
    divider: AppPalette.darkDivider,
    link: AppPalette.darkLink,
    dockCapsule: AppPalette.darkDockCapsule,
    dockInactiveIcon: AppPalette.darkDockInactiveIcon,
    dockActiveBg: AppPalette.darkDockActiveBg,
    dockActiveIcon: AppPalette.darkDockActiveIcon,
    dockPlusBg: AppPalette.darkDockPlusBg,
    dockPlusIcon: AppPalette.darkDockPlusIcon,
    success: AppPalette.darkSuccess,
    successBg: AppPalette.darkSuccessBg,
    successBorder: AppPalette.darkSuccessBorder,
    error: AppPalette.darkError,
    errorBg: AppPalette.darkErrorBg,
    errorBorder: AppPalette.darkErrorBorder,
    warning: AppPalette.darkWarning,
    warningBg: AppPalette.darkWarningBg,
    warningBorder: AppPalette.darkWarningBorder,
    info: AppPalette.darkInfo,
    infoBg: AppPalette.darkInfoBg,
    infoBorder: AppPalette.darkInfoBorder,
    primaryHover: AppPalette.darkPrimaryHover,
    primaryPressed: AppPalette.darkPrimaryPressed,
    primaryFocus: AppPalette.darkPrimaryFocus,
    primaryDisabledBg: AppPalette.darkPrimaryDisabledBg,
    primaryDisabledText: AppPalette.darkPrimaryDisabledText,
    secondaryText: AppPalette.darkSecondaryText,
    secondaryHoverBg: AppPalette.darkSecondaryHoverBg,
    secondaryPressedBg: AppPalette.darkSecondaryPressedBg,
    secondaryFocusRing: AppPalette.darkSecondaryFocusRing,
    inputBorderDefault: AppPalette.darkInputBorderDefault,
    inputBorderHover: AppPalette.darkInputBorderHover,
    inputBorderFocus: AppPalette.darkInputBorderFocus,
    inputBorderError: AppPalette.darkInputBorderError,
    inputSurfaceFocus: AppPalette.darkInputSurfaceFocus,
    focusRing: AppPalette.darkFocusRing,
    focusRingSoft: AppPalette.darkFocusRingSoft,
  );

  @override
  AppColors copyWith({
    Color? page,
    Color? surface,
    Color? surfaceSecondary,
    Color? controlSurface,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? primary,
    Color? onPrimary,
    Color? accentSoft,
    Color? border,
    Color? divider,
    Color? link,
    Color? dockCapsule,
    Color? dockInactiveIcon,
    Color? dockActiveBg,
    Color? dockActiveIcon,
    Color? dockPlusBg,
    Color? dockPlusIcon,
    Color? success,
    Color? successBg,
    Color? successBorder,
    Color? error,
    Color? errorBg,
    Color? errorBorder,
    Color? warning,
    Color? warningBg,
    Color? warningBorder,
    Color? info,
    Color? infoBg,
    Color? infoBorder,
    Color? primaryHover,
    Color? primaryPressed,
    Color? primaryFocus,
    Color? primaryDisabledBg,
    Color? primaryDisabledText,
    Color? secondaryText,
    Color? secondaryHoverBg,
    Color? secondaryPressedBg,
    Color? secondaryFocusRing,
    Color? inputBorderDefault,
    Color? inputBorderHover,
    Color? inputBorderFocus,
    Color? inputBorderError,
    Color? inputSurfaceFocus,
    Color? focusRing,
    Color? focusRingSoft,
  }) {
    return AppColors(
      page: page ?? this.page,
      surface: surface ?? this.surface,
      surfaceSecondary: surfaceSecondary ?? this.surfaceSecondary,
      controlSurface: controlSurface ?? this.controlSurface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      accentSoft: accentSoft ?? this.accentSoft,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      link: link ?? this.link,
      dockCapsule: dockCapsule ?? this.dockCapsule,
      dockInactiveIcon: dockInactiveIcon ?? this.dockInactiveIcon,
      dockActiveBg: dockActiveBg ?? this.dockActiveBg,
      dockActiveIcon: dockActiveIcon ?? this.dockActiveIcon,
      dockPlusBg: dockPlusBg ?? this.dockPlusBg,
      dockPlusIcon: dockPlusIcon ?? this.dockPlusIcon,
      success: success ?? this.success,
      successBg: successBg ?? this.successBg,
      successBorder: successBorder ?? this.successBorder,
      error: error ?? this.error,
      errorBg: errorBg ?? this.errorBg,
      errorBorder: errorBorder ?? this.errorBorder,
      warning: warning ?? this.warning,
      warningBg: warningBg ?? this.warningBg,
      warningBorder: warningBorder ?? this.warningBorder,
      info: info ?? this.info,
      infoBg: infoBg ?? this.infoBg,
      infoBorder: infoBorder ?? this.infoBorder,
      primaryHover: primaryHover ?? this.primaryHover,
      primaryPressed: primaryPressed ?? this.primaryPressed,
      primaryFocus: primaryFocus ?? this.primaryFocus,
      primaryDisabledBg: primaryDisabledBg ?? this.primaryDisabledBg,
      primaryDisabledText: primaryDisabledText ?? this.primaryDisabledText,
      secondaryText: secondaryText ?? this.secondaryText,
      secondaryHoverBg: secondaryHoverBg ?? this.secondaryHoverBg,
      secondaryPressedBg: secondaryPressedBg ?? this.secondaryPressedBg,
      secondaryFocusRing: secondaryFocusRing ?? this.secondaryFocusRing,
      inputBorderDefault: inputBorderDefault ?? this.inputBorderDefault,
      inputBorderHover: inputBorderHover ?? this.inputBorderHover,
      inputBorderFocus: inputBorderFocus ?? this.inputBorderFocus,
      inputBorderError: inputBorderError ?? this.inputBorderError,
      inputSurfaceFocus: inputSurfaceFocus ?? this.inputSurfaceFocus,
      focusRing: focusRing ?? this.focusRing,
      focusRingSoft: focusRingSoft ?? this.focusRingSoft,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      page: l(page, other.page),
      surface: l(surface, other.surface),
      surfaceSecondary: l(surfaceSecondary, other.surfaceSecondary),
      controlSurface: l(controlSurface, other.controlSurface),
      textPrimary: l(textPrimary, other.textPrimary),
      textSecondary: l(textSecondary, other.textSecondary),
      textMuted: l(textMuted, other.textMuted),
      primary: l(primary, other.primary),
      onPrimary: l(onPrimary, other.onPrimary),
      accentSoft: l(accentSoft, other.accentSoft),
      border: l(border, other.border),
      divider: l(divider, other.divider),
      link: l(link, other.link),
      dockCapsule: l(dockCapsule, other.dockCapsule),
      dockInactiveIcon: l(dockInactiveIcon, other.dockInactiveIcon),
      dockActiveBg: l(dockActiveBg, other.dockActiveBg),
      dockActiveIcon: l(dockActiveIcon, other.dockActiveIcon),
      dockPlusBg: l(dockPlusBg, other.dockPlusBg),
      dockPlusIcon: l(dockPlusIcon, other.dockPlusIcon),
      success: l(success, other.success),
      successBg: l(successBg, other.successBg),
      successBorder: l(successBorder, other.successBorder),
      error: l(error, other.error),
      errorBg: l(errorBg, other.errorBg),
      errorBorder: l(errorBorder, other.errorBorder),
      warning: l(warning, other.warning),
      warningBg: l(warningBg, other.warningBg),
      warningBorder: l(warningBorder, other.warningBorder),
      info: l(info, other.info),
      infoBg: l(infoBg, other.infoBg),
      infoBorder: l(infoBorder, other.infoBorder),
      primaryHover: l(primaryHover, other.primaryHover),
      primaryPressed: l(primaryPressed, other.primaryPressed),
      primaryFocus: l(primaryFocus, other.primaryFocus),
      primaryDisabledBg: l(primaryDisabledBg, other.primaryDisabledBg),
      primaryDisabledText: l(primaryDisabledText, other.primaryDisabledText),
      secondaryText: l(secondaryText, other.secondaryText),
      secondaryHoverBg: l(secondaryHoverBg, other.secondaryHoverBg),
      secondaryPressedBg: l(secondaryPressedBg, other.secondaryPressedBg),
      secondaryFocusRing: l(secondaryFocusRing, other.secondaryFocusRing),
      inputBorderDefault: l(inputBorderDefault, other.inputBorderDefault),
      inputBorderHover: l(inputBorderHover, other.inputBorderHover),
      inputBorderFocus: l(inputBorderFocus, other.inputBorderFocus),
      inputBorderError: l(inputBorderError, other.inputBorderError),
      inputSurfaceFocus: l(inputSurfaceFocus, other.inputSurfaceFocus),
      focusRing: l(focusRing, other.focusRing),
      focusRingSoft: l(focusRingSoft, other.focusRingSoft),
    );
  }
}

extension AppColorsX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
