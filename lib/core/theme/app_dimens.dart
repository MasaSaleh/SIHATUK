import 'package:flutter/widgets.dart';

/// SIHATUK Mobile Design System v1.0 — sections 04, 05, 07.
/// Reference viewport: 390 px wide.

/// 04 · Spacing scale and layout placements.
abstract final class AppSpacing {
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;

  /// Page left/right gutters.
  static const double pageGutter = 16;

  /// Header to first content.
  static const double headerToContent = 20;

  /// Between major sections (20–24).
  static const double sectionGap = 24;
  static const double sectionGapCompact = 20;

  /// Between related elements (12–16).
  static const double relatedGap = 16;
  static const double relatedGapCompact = 12;

  /// Input label to input.
  static const double labelToInput = 8;

  /// Input to helper / validation text (6–8).
  static const double inputToHelper = 6;

  /// Card padding.
  static const double cardPadding = 16;

  /// Bottom space when the floating dock is visible (112–144).
  /// Add `MediaQuery.paddingOf(context).bottom` for the safe area.
  static const double dockBottomSpace = 128;

  static const EdgeInsets page = EdgeInsets.symmetric(horizontal: pageGutter);
  static const EdgeInsets card = EdgeInsets.all(cardPadding);
}

/// 05 · Radius and borders.
abstract final class AppRadius {
  static const double badge = 8;
  static const double input = 12;
  static const double button = 12;
  static const double card = 16;

  /// Bottom sheet (20–24).
  static const double sheet = 24;
  static const double pill = 999;

  static const double dividerWidth = 1;

  static const BorderRadius badgeAll = BorderRadius.all(Radius.circular(badge));
  static const BorderRadius inputAll = BorderRadius.all(Radius.circular(input));
  static const BorderRadius buttonAll = BorderRadius.all(Radius.circular(button));
  static const BorderRadius cardAll = BorderRadius.all(Radius.circular(card));
  static const BorderRadius sheetTop =
      BorderRadius.vertical(top: Radius.circular(sheet));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
}

/// 07 · Component dimensions.
abstract final class AppSizes {
  static const double topAppBarHeight = 64;
  static const double backTarget = 40;

  /// Notification target: at least 40, prefer 44.
  static const double notificationTarget = 44;
  static const double avatar = 36;
  static const double inputMinHeight = 52;
  static const double primaryCtaHeight = 50;

  /// Secondary CTA (44–48).
  static const double secondaryCtaHeight = 48;
  static const double minTouchTarget = 44;

  /// Icons (20–24).
  static const double icon = 24;
  static const double iconSmall = 20;

  /// OTP: six boxes, 46–50 px each, responsive.
  static const int otpLength = 6;
  static const double otpBoxMin = 46;
  static const double otpBoxMax = 50;

  static const double dockCapsuleHeight = 56;
  static const double dockAddButton = 56;
  static const Size toggle = Size(52, 32);

  /// Focus ring (Interaction appendix 04).
  static const double focusRingWidth = 2;
  static const double focusRingOffset = 2;
}
