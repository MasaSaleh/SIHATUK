# SIHATUK Theme

نظام التصميم لتطبيق SIHATUK للموبايل على Flutter: الألوان (فاتح وغامق)، والخطوط، والمسافات، والظلال، والحركة، و`ThemeData` جاهز.

المرجع: `design/SIHATUK_Mobile_Design_System_1.pdf` (الإصدار 1.0، مع إضافات ألوان التفاعل 1.1).

## الاستخدام بالتطبيق

بـ `pubspec.yaml` تبع التطبيق:

```yaml
dependencies:
  sihatuk_theme:
    git:
      url: https://github.com/MasaSaleh/SIHATUK.git
      ref: main
```

```dart
import 'package:sihatuk_theme/sihatuk_theme.dart';

MaterialApp(
  theme: AppTheme.light,
  darkTheme: AppTheme.dark,
  // ...
);

// جوّا أي Widget:
final c = context.colors;      // c.primary, c.success, c.errorBg ...
AppSpacing.pageGutter;         // 16
AppRadius.cardAll;             // 16
AppShadows.of(context).e2;     // ظل الـ dock
AppTypography.pageHeadline;    // 22/28, 600
```

الخطوط (IBM Plex Sans و IBM Plex Sans Arabic) موجودة جوّا الحزمة، فالتطبيق ما بيحتاج يضيفها.

## تعديل الألوان

كل الألوان مكتوبة بمكان واحد: `design/generate_tokens.py`. عدّل اللون هناك، وبعدين من مجلد المشروع شغّل:

```
python design/generate_tokens.py
```

بيحدّث `design/colors.json` و `design/colors.css` و `app_palette.dart` و `app_colors.dart` مع بعض.

## الملفات

| الملف | المحتوى |
|---|---|
| `lib/core/theme/app_palette.dart` | قيم الألوان (مولّد) |
| `lib/core/theme/app_colors.dart` | `context.colors` (مولّد) |
| `lib/core/theme/app_dimens.dart` | المسافات، الحواف، قياسات المكونات |
| `lib/core/theme/app_effects.dart` | الظلال والحركة |
| `lib/core/theme/app_typography.dart` | الخطوط وأحجام النصوص |
| `lib/core/theme/app_theme.dart` | `AppTheme.light` / `AppTheme.dark` |
| `assets/fonts/` | ملفات الخطوط (رخصة OFL) |
