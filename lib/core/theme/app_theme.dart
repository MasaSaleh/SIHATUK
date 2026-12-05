import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_dimens.dart';
import 'app_effects.dart';
import 'app_palette.dart';
import 'app_typography.dart';

/// SIHATUK ThemeData (Mobile Design System v1.0 + Interaction tokens v1.1).
abstract final class AppTheme {
  static ThemeData get light => _build(
        colors: AppColors.light,
        brightness: Brightness.light,
        onError: AppPalette.lightOnError,
      );

  static ThemeData get dark => _build(
        colors: AppColors.dark,
        brightness: Brightness.dark,
        onError: AppPalette.darkOnError,
      );

  static ThemeData _build({
    required AppColors colors,
    required Brightness brightness,
    required Color onError,
  }) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.accentSoft,
      onPrimaryContainer: colors.primary,
      secondary: colors.primary,
      onSecondary: colors.onPrimary,
      secondaryContainer: colors.accentSoft,
      onSecondaryContainer: colors.primary,
      error: colors.error,
      onError: onError,
      errorContainer: colors.errorBg,
      onErrorContainer: colors.error,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      onSurfaceVariant: colors.textSecondary,
      surfaceContainerLowest: colors.page,
      surfaceContainerLow: colors.surfaceSecondary,
      surfaceContainer: colors.surfaceSecondary,
      surfaceContainerHigh: colors.controlSurface,
      surfaceContainerHighest: colors.controlSurface,
      outline: colors.border,
      outlineVariant: colors.divider,
      surfaceTint: Colors.transparent,
      shadow: brightness == Brightness.dark
          ? const Color(0xFF000000)
          : AppPalette.lightTextPrimary,
    );

    final textTheme =
        AppTypography.textTheme(colors.textPrimary, colors.textSecondary);

    OutlineInputBorder inputBorder(Color c, [double w = 1]) =>
        OutlineInputBorder(
          borderRadius: AppRadius.inputAll,
          borderSide: BorderSide(color: c, width: w),
        );

    // Primary filled button (Primary CTA state palette + appendix 01).
    final primaryButton = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
          Size.fromHeight(AppSizes.primaryCtaHeight)),
      shape: const WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: AppRadius.buttonAll)),
      textStyle: WidgetStatePropertyAll(AppTypography.button),
      elevation: const WidgetStatePropertyAll(0),
      animationDuration: AppMotion.buttonPress,
      backgroundColor: WidgetStateProperty.resolveWith((s) {
        if (s.contains(WidgetState.disabled)) return colors.primaryDisabledBg;
        if (s.contains(WidgetState.pressed)) return colors.primaryPressed;
        if (s.contains(WidgetState.hovered)) return colors.primaryHover;
        return colors.primary;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.disabled)
              ? colors.primaryDisabledText
              : colors.onPrimary),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      side: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.focused)
              ? BorderSide(
                  color: colors.focusRing,
                  width: AppSizes.focusRingWidth,
                  strokeAlign: BorderSide.strokeAlignOutside)
              : BorderSide.none),
    );

    // Secondary / ghost actions (appendix 02).
    final secondaryButton = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
          Size(AppSizes.minTouchTarget, AppSizes.secondaryCtaHeight)),
      shape: const WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: AppRadius.buttonAll)),
      textStyle: WidgetStatePropertyAll(AppTypography.fieldLabel),
      animationDuration: AppMotion.buttonPress,
      foregroundColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.disabled)
              ? colors.primaryDisabledText
              : colors.secondaryText),
      backgroundColor: WidgetStateProperty.resolveWith((s) {
        if (s.contains(WidgetState.pressed)) return colors.secondaryPressedBg;
        if (s.contains(WidgetState.hovered)) return colors.secondaryHoverBg;
        return Colors.transparent;
      }),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      side: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.focused)
              ? BorderSide(
                  color: colors.secondaryFocusRing,
                  width: AppSizes.focusRingWidth,
                  strokeAlign: BorderSide.strokeAlignOutside)
              : BorderSide(color: colors.border)),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: AppTypography.fontFamily,
      fontFamilyFallback: const [AppTypography.fontFamilyArabic],
      textTheme: textTheme,
      scaffoldBackgroundColor: colors.page,
      canvasColor: colors.page,
      dividerColor: colors.divider,
      dividerTheme: DividerThemeData(
          color: colors.divider, thickness: AppRadius.dividerWidth, space: 1),
      focusColor: colors.focusRingSoft,
      hoverColor: colors.secondaryHoverBg,
      splashFactory: NoSplash.splashFactory,
      iconTheme: IconThemeData(color: colors.textSecondary, size: AppSizes.icon),
      appBarTheme: AppBarTheme(
        toolbarHeight: AppSizes.topAppBarHeight,
        backgroundColor: colors.page,
        foregroundColor: colors.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleMedium,
      ),
      filledButtonTheme: FilledButtonThemeData(style: primaryButton),
      elevatedButtonTheme: ElevatedButtonThemeData(style: primaryButton),
      outlinedButtonTheme: OutlinedButtonThemeData(style: secondaryButton),
      textButtonTheme: TextButtonThemeData(
        style: secondaryButton.copyWith(
          foregroundColor: WidgetStatePropertyAll(colors.link),
          side: WidgetStateProperty.resolveWith((s) =>
              s.contains(WidgetState.focused)
                  ? BorderSide(
                      color: colors.secondaryFocusRing,
                      width: AppSizes.focusRingWidth)
                  : BorderSide.none),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.controlSurface,
        hoverColor: Colors.transparent,
        constraints:
            const BoxConstraints(minHeight: AppSizes.inputMinHeight),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: AppTypography.body.copyWith(color: colors.textMuted),
        labelStyle: AppTypography.fieldLabel.copyWith(color: colors.textPrimary),
        helperStyle: AppTypography.caption.copyWith(color: colors.textSecondary),
        errorStyle: AppTypography.caption
            .copyWith(color: colors.error, fontWeight: FontWeight.w500),
        floatingLabelBehavior: FloatingLabelBehavior.never,
        border: inputBorder(colors.inputBorderDefault),
        enabledBorder: inputBorder(colors.inputBorderDefault),
        focusedBorder: inputBorder(colors.inputBorderFocus, 2),
        errorBorder: inputBorder(colors.inputBorderError),
        focusedErrorBorder: inputBorder(colors.inputBorderError, 2),
        disabledBorder: inputBorder(colors.divider),
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: BorderSide(color: colors.border),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetTop),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.cardAll),
        titleTextStyle: textTheme.titleMedium,
        contentTextStyle: textTheme.bodyMedium,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected) ? colors.onPrimary : colors.surface),
        trackColor: WidgetStateProperty.resolveWith((s) {
          if (s.contains(WidgetState.disabled)) return colors.primaryDisabledBg;
          return s.contains(WidgetState.selected)
              ? colors.primary
              : colors.border;
        }),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.textPrimary,
        contentTextStyle: AppTypography.body.copyWith(color: colors.page),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.buttonAll),
      ),
      progressIndicatorTheme:
          ProgressIndicatorThemeData(color: colors.primary),
      pageTransitionsTheme: const PageTransitionsTheme(),
      extensions: <ThemeExtension<dynamic>>[colors],
    );
  }
}
