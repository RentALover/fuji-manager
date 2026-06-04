import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/theme.dart';
import '../../core/theme/theme_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentTheme = ref.watch(themeModeNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('设置',
            style: GoogleFonts.dmSerifDisplay(
              fontSize: 20,
              color: isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary,
            )),
      ),
      body: ListView(
        children: [
          _SectionTitle(title: '主题'),
          ...ThemeMode.values.map((mode) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ListTile(
                  leading: Icon(
                    mode == ThemeMode.dark
                        ? Icons.dark_mode
                        : mode == ThemeMode.light
                            ? Icons.light_mode
                            : Icons.brightness_auto,
                    color: currentTheme == mode
                        ? FujiColors.primary
                        : FujiColors.textMuted,
                  ),
                  title: Text(
                    mode.label,
                    style: GoogleFonts.notoSansSc(
                      color: currentTheme == mode
                          ? FujiColors.primary
                          : (isDark
                              ? FujiColors.textPrimary
                              : FujiColors.lightTextPrimary),
                    ),
                  ),
                  trailing: currentTheme == mode
                      ? Icon(Icons.check, color: FujiColors.primary)
                      : null,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  onTap: () => ref
                      .read(themeModeNotifierProvider.notifier)
                      .setThemeMode(mode),
                ),
              )),
          const Divider(height: 32),
          _SectionTitle(title: '关于'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: FujiColors.border, width: 0.5),
                color: isDark ? FujiColors.surface : FujiColors.lightSurface,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('富士暗房',
                      style: GoogleFonts.dmSerifDisplay(
                        fontSize: 22,
                        color: isDark
                            ? FujiColors.textPrimary
                            : FujiColors.lightTextPrimary,
                      )),
                  const SizedBox(height: 8),
                  Text('v1.0.0',
                      style: GoogleFonts.notoSansSc(
                          fontSize: 13, color: FujiColors.textMuted)),
                  const SizedBox(height: 12),
                  Text(
                    '富士暗房\nFujifilm 胶片模拟配方管理工具',
                    style: GoogleFonts.notoSansSc(
                      fontSize: 14,
                      height: 1.6,
                      color: isDark
                          ? FujiColors.textSecondary
                          : FujiColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

extension on ThemeMode {
  String get label {
    switch (this) {
      case ThemeMode.system:
        return '跟随系统';
      case ThemeMode.light:
        return '浅色主题';
      case ThemeMode.dark:
        return '暗房模式';
    }
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: GoogleFonts.notoSansSc(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.5,
          color: FujiColors.primary,
        ),
      ),
    );
  }
}
