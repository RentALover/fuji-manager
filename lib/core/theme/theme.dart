import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Fuji Darkroom 设计系统
class FujiColors {
  FujiColors._();

  // 暗色主题背景层次
  static const Color background = Color(0xFF1A1410);
  static const Color surface = Color(0xFF241E18);
  static const Color card = Color(0xFF2E2720);

  // 浅色主题表面
  static const Color lightScaffold = Color(0xFFFAF5EE);
  static const Color lightSurface = Color(0xFFF5F0E6);
  static const Color lightCard = Color(0xFFFFFBF5);
  static const Color lightInputFill = Color(0xFFF0EBE0);
  static const Color lightTagBg = Color(0xFFE8E2D6);

  // 浅色主题文字
  static const Color lightTextPrimary = Color(0xFF2C2218);
  static const Color lightTextSecondary = Color(0xFF6B5E4E);
  static const Color lightTextMuted = Color(0xFF9B8E7E);

  // 主色调 — 富士胶片标志性金色
  static const Color primary = Color(0xFFE8A850);
  static const Color primaryLight = Color(0xFFF0C878);
  static const Color primaryDark = Color(0xFFB88230);

  // 暗房安全灯 — 暖红
  static const Color accent = Color(0xFFC05040);
  static const Color accentLight = Color(0xFFE07060);

  // 暗色主题文字 — 相纸般的暖白
  static const Color textPrimary = Color(0xFFF5F0E6);
  static const Color textSecondary = Color(0xFFA09880);
  static const Color textMuted = Color(0xFF706858);

  // 边框
  static const Color border = Color(0x334A4030);
  static const Color lightBorder = Color(0x1A5C4C3C);

  // 功能色
  static const Color success = Color(0xFF5B8C5A);
  static const Color error = Color(0xFFC05040);
  static const Color favorite = Color(0xFFE8A850);

  /// 胶片模拟 → 展示色
  static Color simColor(String filmSimulation) {
    switch (filmSimulation) {
      case 'CLASSIC_CHROME':
        return const Color(0xFF7BA0C0);
      case 'CLASSIC_NEG':
        return const Color(0xFF8BA888);
      case 'REALA_ACE':
        return const Color(0xFFC8A888);
      case 'PROVIA':
        return const Color(0xFF8BB8D0);
      case 'VELVIA':
        return const Color(0xFFD08878);
      case 'ASTIA':
        return const Color(0xFFC8A0B0);
      case 'ETERNA':
      case 'ETERNA_BLEACH_BYPASS':
        return const Color(0xFF8898B8);
      case 'ACROS':
      case 'ACROS_YE':
      case 'ACROS_R':
      case 'ACROS_G':
        return const Color(0xFF909090);
      case 'NOSTALGIC_NEG':
        return const Color(0xFFA8B898);
      case 'PRO_NEG_HI':
        return const Color(0xFFC8B098);
      case 'PRO_NEG_STD':
        return const Color(0xFFC0B090);
      case 'SEPIA':
        return const Color(0xFFB09878);
      default:
        return primary;
    }
  }
}

ThemeData fujiLightTheme() {
  return _buildTheme(Brightness.light);
}

ThemeData fujiDarkTheme() {
  return _buildTheme(Brightness.dark);
}

ThemeData _buildTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;

  final textColor = isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary;
  final secondaryTextColor = isDark ? FujiColors.textSecondary : FujiColors.lightTextSecondary;
  final mutedTextColor = isDark ? FujiColors.textMuted : FujiColors.lightTextMuted;
  final surfaceColor = isDark ? FujiColors.surface : FujiColors.lightSurface;
  final scaffoldColor = isDark ? FujiColors.background : FujiColors.lightScaffold;
  final cardColor = isDark ? FujiColors.card : FujiColors.lightCard;
  final inputFill = isDark ? FujiColors.surface : FujiColors.lightInputFill;
  final borderColor = isDark ? FujiColors.border : FujiColors.lightBorder;

  final textTheme = GoogleFonts.dmSerifDisplayTextTheme(
    ThemeData.dark().textTheme,
  );

  final bodyFont = GoogleFonts.notoSansSc(
    textStyle: TextStyle(color: textColor),
  );

  final mergedTextTheme = textTheme.copyWith(
    displayLarge: GoogleFonts.dmSerifDisplay(
      fontSize: 32, fontWeight: FontWeight.w400, letterSpacing: -0.5, color: textColor,
    ),
    displayMedium: GoogleFonts.dmSerifDisplay(
      fontSize: 28, fontWeight: FontWeight.w400, letterSpacing: -0.3, color: textColor,
    ),
    displaySmall: GoogleFonts.dmSerifDisplay(
      fontSize: 24, fontWeight: FontWeight.w400, color: textColor,
    ),
    headlineMedium: GoogleFonts.dmSerifDisplay(
      fontSize: 20, fontWeight: FontWeight.w400, color: textColor,
    ),
    headlineSmall: GoogleFonts.dmSerifDisplay(
      fontSize: 18, fontWeight: FontWeight.w400,
      color: isDark ? FujiColors.primary : FujiColors.primaryDark,
    ),
    titleLarge: bodyFont.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
    titleMedium: bodyFont.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
    titleSmall: bodyFont.copyWith(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.5),
    bodyLarge: bodyFont.copyWith(fontSize: 16, fontWeight: FontWeight.w400, height: 1.6),
    bodyMedium: bodyFont.copyWith(fontSize: 14, fontWeight: FontWeight.w400, height: 1.5),
    bodySmall: bodyFont.copyWith(
      fontSize: 12, fontWeight: FontWeight.w400, height: 1.4, color: secondaryTextColor,
    ),
    labelLarge: bodyFont.copyWith(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 1.0),
    labelMedium: bodyFont.copyWith(fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 0.5),
    labelSmall: bodyFont.copyWith(
      fontSize: 10, fontWeight: FontWeight.w500, letterSpacing: 1.5, color: mutedTextColor,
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
      surface: surfaceColor,
      onSurface: textColor,
      error: FujiColors.error,
      onError: Colors.white,
      surfaceContainerHighest: cardColor,
      onSurfaceVariant: secondaryTextColor,
      outline: borderColor,
      outlineVariant: borderColor,
    ),
    textTheme: mergedTextTheme,
    scaffoldBackgroundColor: scaffoldColor,
    appBarTheme: AppBarTheme(
      backgroundColor: scaffoldColor,
      foregroundColor: textColor,
      elevation: 0,
      scrolledUnderElevation: 1,
      centerTitle: false,
      titleTextStyle: GoogleFonts.dmSerifDisplay(
        fontSize: 20, fontWeight: FontWeight.w400, color: textColor,
      ),
    ),
    cardTheme: CardThemeData(
      color: cardColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor, width: 0.5),
      ),
      margin: const EdgeInsets.only(bottom: 10),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: inputFill,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: FujiColors.primary, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelStyle: bodyFont.copyWith(color: secondaryTextColor),
      hintStyle: bodyFont.copyWith(color: mutedTextColor),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: FujiColors.primary,
      foregroundColor: Colors.black,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: inputFill,
      selectedColor: FujiColors.primary.withAlpha(40),
      labelStyle: bodyFont.copyWith(fontSize: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: borderColor),
      ),
    ),
    dividerTheme: DividerThemeData(color: borderColor, thickness: 0.5),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: cardColor,
      contentTextStyle: bodyFont.copyWith(color: textColor),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      behavior: SnackBarBehavior.floating,
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: FujiColors.primary,
      inactiveTrackColor: borderColor,
      thumbColor: FujiColors.primary,
      overlayColor: FujiColors.primary.withAlpha(30),
      valueIndicatorColor: FujiColors.primary,
      valueIndicatorTextStyle: bodyFont.copyWith(
        color: Colors.black, fontWeight: FontWeight.w600, fontSize: 12,
      ),
    ),
  );
}
