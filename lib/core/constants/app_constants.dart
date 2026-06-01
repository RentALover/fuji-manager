class AppConstants {
  AppConstants._();

  // 白平衡偏移
  static const int wbShiftMin = -9;
  static const int wbShiftMax = 9;
  static const int wbShiftDefault = 0;

  // 色温范围 (K)
  static const int kelvinMin = 2500;
  static const int kelvinMax = 10000;
  static const int kelvinDefault = 5500;

  // 色调曲线
  static const int toneCurveMin = -2;
  static const int toneCurveMax = 4;
  static const int toneCurveDefault = 0;

  // 色彩/锐度/高ISO降噪
  static const int imageAdjustMin = -4;
  static const int imageAdjustMax = 4;
  static const int imageAdjustDefault = 0;

  // 清晰度
  static const int clarityMin = -5;
  static const int clarityMax = 5;
  static const int clarityDefault = 0;

  // 默认值
  static const String defaultFilmSimulation = 'PROVIA';
  static const String defaultDynamicRange = 'AUTO';
  static const String defaultCameraModel = 'X-T30III';
  static const String defaultGrainSize = 'SMALL';

  // 数据库版本
  static const int dbVersion = 2;
}
