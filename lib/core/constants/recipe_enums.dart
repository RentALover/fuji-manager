import 'package:json_annotation/json_annotation.dart';

enum FilmSimulation {
  @JsonValue('PROVIA')
  provia,
  @JsonValue('VELVIA')
  velvia,
  @JsonValue('ASTIA')
  astia,
  @JsonValue('CLASSIC_CHROME')
  classicChrome,
  @JsonValue('REALA_ACE')
  realaAce,
  @JsonValue('PRO_NEG_HI')
  proNegHi,
  @JsonValue('PRO_NEG_STD')
  proNegStd,
  @JsonValue('CLASSIC_NEG')
  classicNeg,
  @JsonValue('NOSTALGIC_NEG')
  nostalgicNeg,
  @JsonValue('ETERNA')
  eterna,
  @JsonValue('ETERNA_BLEACH_BYPASS')
  eternaBleachBypass,
  @JsonValue('ACROS')
  acros,
  @JsonValue('ACROS_YE')
  acrosYe,
  @JsonValue('ACROS_R')
  acrosR,
  @JsonValue('ACROS_G')
  acrosG,
  @JsonValue('SEPIA')
  sepia,
}

enum GrainEffect {
  @JsonValue('OFF')
  off,
  @JsonValue('WEAK')
  weak,
  @JsonValue('STRONG')
  strong,
}

enum GrainSize {
  @JsonValue('SMALL')
  small,
  @JsonValue('LARGE')
  large,
}

enum ColorChromeEffect {
  @JsonValue('OFF')
  off,
  @JsonValue('WEAK')
  weak,
  @JsonValue('STRONG')
  strong,
}

enum WhiteBalance {
  @JsonValue('AUTO_WHITE_PRIORITY')
  autoWhitePriority,
  @JsonValue('AUTO')
  auto,
  @JsonValue('AUTO_AMBIENT_PRIORITY')
  autoAmbientPriority,
  @JsonValue('KELVIN')
  kelvin,
  @JsonValue('DAYLIGHT')
  daylight,
  @JsonValue('SHADE')
  shade,
  @JsonValue('FLUORESCENT_1')
  fluorescent1,
  @JsonValue('FLUORESCENT_2')
  fluorescent2,
  @JsonValue('FLUORESCENT_3')
  fluorescent3,
  @JsonValue('INCANDESCENT')
  incandescent,
  @JsonValue('UNDERWATER')
  underwater,
}

enum DynamicRange {
  @JsonValue('AUTO')
  auto,
  @JsonValue('DR100')
  dr100,
  @JsonValue('DR200')
  dr200,
  @JsonValue('DR400')
  dr400,
}

enum DRangePriority {
  @JsonValue('OFF')
  off,
  @JsonValue('WEAK')
  weak,
  @JsonValue('STRONG')
  strong,
}

enum PortraitEnhancement {
  @JsonValue('OFF')
  off,
  @JsonValue('WEAK')
  weak,
  @JsonValue('STRONG')
  strong,
}

extension FilmSimulationLabel on FilmSimulation {
  String get label {
    switch (this) {
      case FilmSimulation.provia:
        return 'PROVIA / 标准';
      case FilmSimulation.velvia:
        return 'VELVIA / 鲜艳';
      case FilmSimulation.astia:
        return 'ASTIA / 柔和';
      case FilmSimulation.classicChrome:
        return 'Classic Chrome / 经典正片';
      case FilmSimulation.realaAce:
        return 'Reala Ace';
      case FilmSimulation.proNegHi:
        return 'PRO Neg. Hi';
      case FilmSimulation.proNegStd:
        return 'PRO Neg. Std';
      case FilmSimulation.classicNeg:
        return 'Classic Neg. / 经典负片';
      case FilmSimulation.nostalgicNeg:
        return 'Nostalgic Neg. / 怀旧负片';
      case FilmSimulation.eterna:
        return 'ETERNA / 影院';
      case FilmSimulation.eternaBleachBypass:
        return 'ETERNA 漂白效果';
      case FilmSimulation.acros:
        return 'ACROS';
      case FilmSimulation.acrosYe:
        return 'ACROS + 黄滤镜';
      case FilmSimulation.acrosR:
        return 'ACROS + 红滤镜';
      case FilmSimulation.acrosG:
        return 'ACROS + 绿滤镜';
      case FilmSimulation.sepia:
        return '棕褐色';
    }
  }

  String get shortLabel {
    switch (this) {
      case FilmSimulation.provia:
        return 'PROVIA';
      case FilmSimulation.velvia:
        return 'VELVIA';
      case FilmSimulation.astia:
        return 'ASTIA';
      case FilmSimulation.classicChrome:
        return 'CC';
      case FilmSimulation.realaAce:
        return 'Reala Ace';
      case FilmSimulation.proNegHi:
        return 'Pro Neg Hi';
      case FilmSimulation.proNegStd:
        return 'Pro Neg Std';
      case FilmSimulation.classicNeg:
        return 'NC';
      case FilmSimulation.nostalgicNeg:
        return 'NN';
      case FilmSimulation.eterna:
        return 'ETERNA';
      case FilmSimulation.eternaBleachBypass:
        return 'Eterna BB';
      case FilmSimulation.acros:
        return 'ACROS';
      case FilmSimulation.acrosYe:
        return 'ACROS+Ye';
      case FilmSimulation.acrosR:
        return 'ACROS+R';
      case FilmSimulation.acrosG:
        return 'ACROS+G';
      case FilmSimulation.sepia:
        return 'Sepia';
    }
  }
}

extension GrainEffectLabel on GrainEffect {
  String get label {
    switch (this) {
      case GrainEffect.off:
        return '关';
      case GrainEffect.weak:
        return '弱';
      case GrainEffect.strong:
        return '强';
    }
  }
}

extension GrainSizeLabel on GrainSize {
  String get label {
    switch (this) {
      case GrainSize.small:
        return '小';
      case GrainSize.large:
        return '大';
    }
  }
}

extension ColorChromeEffectLabel on ColorChromeEffect {
  String get label {
    switch (this) {
      case ColorChromeEffect.off:
        return '关';
      case ColorChromeEffect.weak:
        return '弱';
      case ColorChromeEffect.strong:
        return '强';
    }
  }
}

extension WhiteBalanceLabel on WhiteBalance {
  String get label {
    switch (this) {
      case WhiteBalance.autoWhitePriority:
        return 'Auto 白色优先';
      case WhiteBalance.auto:
        return 'Auto';
      case WhiteBalance.autoAmbientPriority:
        return 'Auto 环境优先';
      case WhiteBalance.kelvin:
        return '色温 (K)';
      case WhiteBalance.daylight:
        return '日光';
      case WhiteBalance.shade:
        return '阴影';
      case WhiteBalance.fluorescent1:
        return '荧光灯 - 1';
      case WhiteBalance.fluorescent2:
        return '荧光灯 - 2';
      case WhiteBalance.fluorescent3:
        return '荧光灯 - 3';
      case WhiteBalance.incandescent:
        return '白炽灯';
      case WhiteBalance.underwater:
        return '潜水';
    }
  }
}

extension DynamicRangeLabel on DynamicRange {
  String get label {
    switch (this) {
      case DynamicRange.auto:
        return '自动';
      case DynamicRange.dr100:
        return 'DR100';
      case DynamicRange.dr200:
        return 'DR200';
      case DynamicRange.dr400:
        return 'DR400';
    }
  }
}

extension DRangePriorityLabel on DRangePriority {
  String get label {
    switch (this) {
      case DRangePriority.off:
        return '关';
      case DRangePriority.weak:
        return '弱';
      case DRangePriority.strong:
        return '强';
    }
  }
}

extension PortraitEnhancementLabel on PortraitEnhancement {
  String get label {
    switch (this) {
      case PortraitEnhancement.off:
        return '关';
      case PortraitEnhancement.weak:
        return '弱';
      case PortraitEnhancement.strong:
        return '强';
    }
  }
}
