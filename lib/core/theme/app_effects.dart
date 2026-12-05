import 'package:flutter/material.dart';

/// SIHATUK Mobile Design System v1.0 — section 06 (elevation)
/// and section 08 + Interaction appendix 07 (motion).

/// 06 · Shadows. Use `AppShadows.of(context).e2` etc.
@immutable
class AppShadows {
  const AppShadows._({required this.e1, required this.e2, required this.e3});

  /// E0: no shadow (text and inputs).
  static const List<BoxShadow> e0 = <BoxShadow>[];

  /// E1: raised controls.
  final List<BoxShadow> e1;

  /// E2: floating dock.
  final List<BoxShadow> e2;

  /// E3: modal / bottom sheet.
  final List<BoxShadow> e3;

  static const AppShadows light = AppShadows._(
    e1: [BoxShadow(color: Color(0x0F172B29), offset: Offset(0, 2), blurRadius: 8)],
    e2: [BoxShadow(color: Color(0x1F172B29), offset: Offset(0, 8), blurRadius: 24)],
    e3: [BoxShadow(color: Color(0x29172B29), offset: Offset(0, 16), blurRadius: 40)],
  );

  static const AppShadows dark = AppShadows._(
    e1: [BoxShadow(color: Color(0x33000000), offset: Offset(0, 2), blurRadius: 8)],
    e2: [BoxShadow(color: Color(0x59000000), offset: Offset(0, 8), blurRadius: 24)],
    e3: [BoxShadow(color: Color(0x73000000), offset: Offset(0, 16), blurRadius: 40)],
  );

  static AppShadows of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

/// 08 · Motion. Respect reduced motion with [AppMotion.resolve].
abstract final class AppMotion {
  static const Duration buttonPress = Duration(milliseconds: 100);
  static const Duration hover = Duration(milliseconds: 150);
  static const Duration inputFocus = Duration(milliseconds: 150);
  static const Duration focusRing = Duration(milliseconds: 150);
  static const Duration enabledChange = Duration(milliseconds: 150);
  static const Duration validation = Duration(milliseconds: 180);
  static const Duration toast = Duration(milliseconds: 200);
  static const Duration screen = Duration(milliseconds: 250);
  static const Duration sheet = Duration(milliseconds: 280);
  static const Duration successReveal = Duration(milliseconds: 250);

  static const Curve standard = Curves.easeOut;
  static const Curve navigation = Curves.easeInOut;
  static const Curve spinner = Curves.linear;

  /// Returns [Duration.zero] when the user asked the OS to reduce motion.
  static Duration resolve(BuildContext context, Duration d) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : d;
}
