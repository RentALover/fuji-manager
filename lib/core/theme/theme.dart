import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Fuji Darkroom 设计系统
class FujiColors {
  FujiColors._();

  // 背景层次 — 模拟暗房的纵深黑
  static const Color background = Color(0xFF1A1410);
  static const Color surface = Color(0xFF241E18);
  static const Color card = Color(0xFF2E2720);

  // 主色调 — 富士胶片标志性金色
  static const Color primary = Color(0xFFE8A850);
  static const Color primaryLight = Color(0xFFF0C878);
  static const Color primaryDark = Color(0xFFB88230);

  // 暗房安全灯 — 暖红
  static const Color accent = Color(0xFFC05040);
  static const Color accentLight = Color(0xFFE07060);

  // 文字 — 相纸般的暖白
  static const Color textPrimary = Color(0xFFF5F0E6);
  static const Color textSecondary = Color(0xFFA09880);
  static const Color textMuted = Color(0xFF706858);

  // 边框 / 分割线
  static const Color border = Color(0x334A4030);

  // 功能色
  static const Color success = Color(0xFF5B8C5A);
  static const Color error = Color(0xFFC05040);
  static const Color favorite = Color(0xFFE8A850);
}

ThemeData fujiLightTheme() {
  return _buildTheme(Brightness.light);
}

ThemeData fujiDarkTheme() {
  return _buildTheme(Brightness.dark);
}

ThemeData _buildTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;

  final textTheme = GoogleFonts.dmSerifDisplayTextTheme(
    ThemeData.dark().textTheme,
  );

  final bodyFont = GoogleFonts.notoSansSc(
    textStyle: TextStyle(color: isDark ? FujiColors.textPrimary : FujiColors.background),
  );

  final mergedTextTheme = textTheme.copyWith(
    displayLarge: GoogleFonts.dmSerifDisplay(
      fontSize: 32,
      fontWeight: FontWeight.w400,
      letterSpacing: -0.5,
      color: isDark ? FujiColors.textPrimary : FujiColors.background,
    ),
    displayMedium: GoogleFonts.dmSerifDisplay(
      fontSize: 28,
      fontWeight: FontWeight.w400,
      letterSpacing: -0.3,
      color: isDark ? FujiColors.textPrimary : FujiColors.background,
    ),
    displaySmall: GoogleFonts.dmSerifDisplay(
      fontSize: 24,
      fontWeight: FontWeight.w400,
      color: isDark ? FujiColors.textPrimary : FujiColors.background,
    ),
    headlineMedium: GoogleFonts.dmSerifDisplay(
      fontSize: 20,
      fontWeight: FontWeight.w400,
      color: isDark ? FujiColors.textPrimary : FujiColors.background,
    ),
    headlineSmall: GoogleFonts.dmSerifDisplay(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      color: isDark ? FujiColors.primary : FujiColors.primaryDark,
    ),
    titleLarge: bodyFont.copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: bodyFont.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w600,
    ),
    titleSmall: bodyFont.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
    ),
    bodyLarge: bodyFont.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.6,
    ),
    bodyMedium: bodyFont.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.5,
    ),
    bodySmall: bodyFont.copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: isDark ? FujiColors.textSecondary : FujiColors.textMuted,
    ),
    labelLarge: bodyFont.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 1.0,
    ),
    labelMedium: bodyFont.copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    ),
    labelSmall: bodyFont.copyWith(
      fontSize: 10,
      fontWeight: FontWeight.w500,
      letterSpacing: 1.5,
      color: FujiColors.textMuted,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: FujiColors.primary,
      onPrimary: Colors.black,
      secondary: FujiColors.accent,
      onSecondary: Colors.white,
      surface: isDark ? FujiColors.surface : const Color(0xFFF5F0E6),
      onSurface: isDark ? FujiColors.textPrimary : FujiColors.background,
      error: FujiColors.error,
      onError: Colors.white,
      surfaceContainerHighest: isDark ? FujiColors.card : const Color(0xFFE8E0D0),
      onSurfaceVariant: isDark ? FujiColors.textSecondary : FujiColors.textMuted,
      outline: FujiColors.border,
      outlineVariant: FujiColors.border,
    ),
    textTheme: mergedTextTheme,
    scaffoldBackgroundColor:
        isDark ? FujiColors.background : const Color(0xFFFAF5EE),
    appBarTheme: AppBarTheme(
      backgroundColor: isDark ? FujiColors.background : const Color(0xFFFAF5EE),
      foregroundColor: isDark ? FujiColors.textPrimary : FujiColors.background,
      elevation: 0,
      scrolledUnderElevation: 1,
      centerTitle: false,
      titleTextStyle: GoogleFonts.dmSerifDisplay(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        color: isDark ? FujiColors.textPrimary : FujiColors.background,
      ),
    ),
    cardTheme: CardThemeData(
      color: isDark ? FujiColors.card : Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isDark ? FujiColors.border : const Color(0x1A000000),
          width: 0.5,
        ),
      ),
      margin: const EdgeInsets.only(bottom: 10),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isDark ? FujiColors.surface : const Color(0xFFF0EBE0),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: FujiColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: FujiColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: FujiColors.primary, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelStyle: bodyFont.copyWith(color: FujiColors.textSecondary),
      hintStyle: bodyFont.copyWith(color: FujiColors.textMuted),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: FujiColors.primary,
      foregroundColor: Colors.black,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: isDark ? FujiColors.surface : const Color(0xFFF0EBE0),
      selectedColor: FujiColors.primary.withAlpha(40),
      labelStyle: bodyFont.copyWith(fontSize: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: FujiColors.border),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: FujiColors.border,
      thickness: 0.5,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: isDark ? FujiColors.card : FujiColors.background,
      contentTextStyle: bodyFont.copyWith(color: FujiColors.textPrimary),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      behavior: SnackBarBehavior.floating,
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: FujiColors.primary,
      inactiveTrackColor: FujiColors.border,
      thumbColor: FujiColors.primary,
      overlayColor: FujiColors.primary.withAlpha(30),
      valueIndicatorColor: FujiColors.primary,
      valueIndicatorTextStyle: bodyFont.copyWith(
        color: Colors.black,
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
    ),
  );
}
