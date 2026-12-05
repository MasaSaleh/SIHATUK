import 'package:flutter/material.dart';

import 'core/theme/app_colors.dart';
import 'core/theme/app_dimens.dart';
import 'core/theme/app_effects.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_typography.dart';

void main() => runApp(const SihatukApp());

class SihatukApp extends StatefulWidget {
  const SihatukApp({super.key});

  @override
  State<SihatukApp> createState() => _SihatukAppState();
}

class _SihatukAppState extends State<SihatukApp> {
  ThemeMode _mode = ThemeMode.light;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIHATUK',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _mode,
      home: DesignPreviewScreen(
        isDark: _mode == ThemeMode.dark,
        onToggleDark: (v) =>
            setState(() => _mode = v ? ThemeMode.dark : ThemeMode.light),
      ),
    );
  }
}

/// Temporary screen that shows the SIHATUK design system in use.
/// Replace it with the first real screen when you start building.
class DesignPreviewScreen extends StatelessWidget {
  const DesignPreviewScreen({
    super.key,
    required this.isDark,
    required this.onToggleDark,
  });

  final bool isDark;
  final ValueChanged<bool> onToggleDark;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SIHATUK'),
        actions: [
          Switch(value: isDark, onChanged: onToggleDark),
          const SizedBox(width: AppSpacing.s8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.pageGutter,
          AppSpacing.headerToContent,
          AppSpacing.pageGutter,
          AppSpacing.s32,
        ),
        children: [
          Text('Change your email', style: text.headlineSmall),
          const SizedBox(height: AppSpacing.s8),
          Text('غيّر بريدك الإلكتروني', style: text.titleMedium),
          const SizedBox(height: AppSpacing.sectionGap),

          Text('New email address', style: text.labelLarge),
          const SizedBox(height: AppSpacing.labelToInput),
          const TextField(
            decoration: InputDecoration(hintText: 'name@example.com'),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: AppSpacing.relatedGap),
          Text('Error state', style: text.labelLarge),
          const SizedBox(height: AppSpacing.labelToInput),
          const TextField(
            decoration: InputDecoration(
              hintText: 'name@example',
              errorText: 'Enter a valid email address.',
            ),
          ),
          const SizedBox(height: AppSpacing.sectionGap),

          FilledButton(onPressed: () {}, child: const Text('Continue')),
          const SizedBox(height: AppSpacing.s12),
          const FilledButton(onPressed: null, child: Text('Disabled')),
          const SizedBox(height: AppSpacing.s12),
          OutlinedButton(onPressed: () {}, child: const Text('Cancel')),
          const SizedBox(height: AppSpacing.sectionGap),

          _StatusBanner(
            icon: Icons.check_circle_outline,
            message: 'Your profile was updated.',
            fg: c.success,
            bg: c.successBg,
            border: c.successBorder,
          ),
          _StatusBanner(
            icon: Icons.error_outline,
            message: 'The code is incorrect or expired.',
            fg: c.error,
            bg: c.errorBg,
            border: c.errorBorder,
          ),
          _StatusBanner(
            icon: Icons.warning_amber_rounded,
            message: 'Unsaved changes will be lost.',
            fg: c.warning,
            bg: c.warningBg,
            border: c.warningBorder,
          ),
          _StatusBanner(
            icon: Icons.info_outline,
            message: 'We sent a 6-digit code to your email.',
            fg: c.info,
            bg: c.infoBg,
            border: c.infoBorder,
          ),
          const SizedBox(height: AppSpacing.relatedGap),

          Container(
            padding: AppSpacing.card,
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: AppRadius.cardAll,
              border: Border.all(color: c.border),
              boxShadow: AppShadows.of(context).e1,
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: AppSizes.avatar / 2,
                  backgroundColor: c.accentSoft,
                  child: Icon(Icons.person, color: c.primary, size: 20),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Card title', style: text.titleMedium),
                      Text('Supporting text', style: text.bodySmall),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s8, vertical: AppSpacing.s4),
                  decoration: BoxDecoration(
                    color: c.accentSoft,
                    borderRadius: AppRadius.badgeAll,
                  ),
                  child: Text('Badge',
                      style: AppTypography.caption.copyWith(color: c.primary)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.icon,
    required this.message,
    required this.fg,
    required this.bg,
    required this.border,
  });

  final IconData icon;
  final String message;
  final Color fg;
  final Color bg;
  final Color border;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.s8),
      padding: const EdgeInsets.all(AppSpacing.s12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.inputAll,
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Icon(icon, color: fg, size: AppSizes.iconSmall),
          const SizedBox(width: AppSpacing.s8),
          Expanded(
            child: Text(message,
                style: AppTypography.supporting.copyWith(color: fg)),
          ),
        ],
      ),
    );
  }
}
