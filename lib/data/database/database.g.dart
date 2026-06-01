// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $RecipesTable extends Recipes with TableInfo<$RecipesTable, Recipe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cameraModelMeta = const VerificationMeta(
    'cameraModel',
  );
  @override
  late final GeneratedColumn<String> cameraModel = GeneratedColumn<String>(
    'camera_model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _filmSimulationMeta = const VerificationMeta(
    'filmSimulation',
  );
  @override
  late final GeneratedColumn<String> filmSimulation = GeneratedColumn<String>(
    'film_simulation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PROVIA'),
  );
  static const VerificationMeta _grainEffectMeta = const VerificationMeta(
    'grainEffect',
  );
  @override
  late final GeneratedColumn<String> grainEffect = GeneratedColumn<String>(
    'grain_effect',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('OFF'),
  );
  static const VerificationMeta _grainSizeMeta = const VerificationMeta(
    'grainSize',
  );
  @override
  late final GeneratedColumn<String> grainSize = GeneratedColumn<String>(
    'grain_size',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('SMALL'),
  );
  static const VerificationMeta _colorChromeEffectMeta = const VerificationMeta(
    'colorChromeEffect',
  );
  @override
  late final GeneratedColumn<String> colorChromeEffect =
      GeneratedColumn<String>(
        'color_chrome_effect',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('OFF'),
      );
  static const VerificationMeta _colorChromeFxBlueMeta = const VerificationMeta(
    'colorChromeFxBlue',
  );
  @override
  late final GeneratedColumn<String> colorChromeFxBlue =
      GeneratedColumn<String>(
        'color_chrome_fx_blue',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('OFF'),
      );
  static const VerificationMeta _whiteBalanceMeta = const VerificationMeta(
    'whiteBalance',
  );
  @override
  late final GeneratedColumn<String> whiteBalance = GeneratedColumn<String>(
    'white_balance',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('AUTO'),
  );
  static const VerificationMeta _wbKelvinMeta = const VerificationMeta(
    'wbKelvin',
  );
  @override
  late final GeneratedColumn<int> wbKelvin = GeneratedColumn<int>(
    'wb_kelvin',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wbShiftRMeta = const VerificationMeta(
    'wbShiftR',
  );
  @override
  late final GeneratedColumn<int> wbShiftR = GeneratedColumn<int>(
    'wb_shift_r',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _wbShiftBMeta = const VerificationMeta(
    'wbShiftB',
  );
  @override
  late final GeneratedColumn<int> wbShiftB = GeneratedColumn<int>(
    'wb_shift_b',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dynamicRangeMeta = const VerificationMeta(
    'dynamicRange',
  );
  @override
  late final GeneratedColumn<String> dynamicRange = GeneratedColumn<String>(
    'dynamic_range',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('AUTO'),
  );
  static const VerificationMeta _dRangePriorityMeta = const VerificationMeta(
    'dRangePriority',
  );
  @override
  late final GeneratedColumn<String> dRangePriority = GeneratedColumn<String>(
    'd_range_priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('OFF'),
  );
  static const VerificationMeta _highlightToneMeta = const VerificationMeta(
    'highlightTone',
  );
  @override
  late final GeneratedColumn<int> highlightTone = GeneratedColumn<int>(
    'highlight_tone',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _shadowToneMeta = const VerificationMeta(
    'shadowTone',
  );
  @override
  late final GeneratedColumn<int> shadowTone = GeneratedColumn<int>(
    'shadow_tone',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sharpnessMeta = const VerificationMeta(
    'sharpness',
  );
  @override
  late final GeneratedColumn<int> sharpness = GeneratedColumn<int>(
    'sharpness',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _highIsoNrMeta = const VerificationMeta(
    'highIsoNr',
  );
  @override
  late final GeneratedColumn<int> highIsoNr = GeneratedColumn<int>(
    'high_iso_nr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _clarityMeta = const VerificationMeta(
    'clarity',
  );
  @override
  late final GeneratedColumn<int> clarity = GeneratedColumn<int>(
    'clarity',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _portraitEnhancementMeta =
      const VerificationMeta('portraitEnhancement');
  @override
  late final GeneratedColumn<String> portraitEnhancement =
      GeneratedColumn<String>(
        'portrait_enhancement',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    cameraModel,
    filmSimulation,
    grainEffect,
    grainSize,
    colorChromeEffect,
    colorChromeFxBlue,
    whiteBalance,
    wbKelvin,
    wbShiftR,
    wbShiftB,
    dynamicRange,
    dRangePriority,
    highlightTone,
    shadowTone,
    color,
    sharpness,
    highIsoNr,
    clarity,
    portraitEnhancement,
    notes,
    isFavorite,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Recipe> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('camera_model')) {
      context.handle(
        _cameraModelMeta,
        cameraModel.isAcceptableOrUnknown(
          data['camera_model']!,
          _cameraModelMeta,
        ),
      );
    }
    if (data.containsKey('film_simulation')) {
      context.handle(
        _filmSimulationMeta,
        filmSimulation.isAcceptableOrUnknown(
          data['film_simulation']!,
          _filmSimulationMeta,
        ),
      );
    }
    if (data.containsKey('grain_effect')) {
      context.handle(
        _grainEffectMeta,
        grainEffect.isAcceptableOrUnknown(
          data['grain_effect']!,
          _grainEffectMeta,
        ),
      );
    }
    if (data.containsKey('grain_size')) {
      context.handle(
        _grainSizeMeta,
        grainSize.isAcceptableOrUnknown(data['grain_size']!, _grainSizeMeta),
      );
    }
    if (data.containsKey('color_chrome_effect')) {
      context.handle(
        _colorChromeEffectMeta,
        colorChromeEffect.isAcceptableOrUnknown(
          data['color_chrome_effect']!,
          _colorChromeEffectMeta,
        ),
      );
    }
    if (data.containsKey('color_chrome_fx_blue')) {
      context.handle(
        _colorChromeFxBlueMeta,
        colorChromeFxBlue.isAcceptableOrUnknown(
          data['color_chrome_fx_blue']!,
          _colorChromeFxBlueMeta,
        ),
      );
    }
    if (data.containsKey('white_balance')) {
      context.handle(
        _whiteBalanceMeta,
        whiteBalance.isAcceptableOrUnknown(
          data['white_balance']!,
          _whiteBalanceMeta,
        ),
      );
    }
    if (data.containsKey('wb_kelvin')) {
      context.handle(
        _wbKelvinMeta,
        wbKelvin.isAcceptableOrUnknown(data['wb_kelvin']!, _wbKelvinMeta),
      );
    }
    if (data.containsKey('wb_shift_r')) {
      context.handle(
        _wbShiftRMeta,
        wbShiftR.isAcceptableOrUnknown(data['wb_shift_r']!, _wbShiftRMeta),
      );
    }
    if (data.containsKey('wb_shift_b')) {
      context.handle(
        _wbShiftBMeta,
        wbShiftB.isAcceptableOrUnknown(data['wb_shift_b']!, _wbShiftBMeta),
      );
    }
    if (data.containsKey('dynamic_range')) {
      context.handle(
        _dynamicRangeMeta,
        dynamicRange.isAcceptableOrUnknown(
          data['dynamic_range']!,
          _dynamicRangeMeta,
        ),
      );
    }
    if (data.containsKey('d_range_priority')) {
      context.handle(
        _dRangePriorityMeta,
        dRangePriority.isAcceptableOrUnknown(
          data['d_range_priority']!,
          _dRangePriorityMeta,
        ),
      );
    }
    if (data.containsKey('highlight_tone')) {
      context.handle(
        _highlightToneMeta,
        highlightTone.isAcceptableOrUnknown(
          data['highlight_tone']!,
          _highlightToneMeta,
        ),
      );
    }
    if (data.containsKey('shadow_tone')) {
      context.handle(
        _shadowToneMeta,
        shadowTone.isAcceptableOrUnknown(data['shadow_tone']!, _shadowToneMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('sharpness')) {
      context.handle(
        _sharpnessMeta,
        sharpness.isAcceptableOrUnknown(data['sharpness']!, _sharpnessMeta),
      );
    }
    if (data.containsKey('high_iso_nr')) {
      context.handle(
        _highIsoNrMeta,
        highIsoNr.isAcceptableOrUnknown(data['high_iso_nr']!, _highIsoNrMeta),
      );
    }
    if (data.containsKey('clarity')) {
      context.handle(
        _clarityMeta,
        clarity.isAcceptableOrUnknown(data['clarity']!, _clarityMeta),
      );
    }
    if (data.containsKey('portrait_enhancement')) {
      context.handle(
        _portraitEnhancementMeta,
        portraitEnhancement.isAcceptableOrUnknown(
          data['portrait_enhancement']!,
          _portraitEnhancementMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Recipe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Recipe(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      cameraModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}camera_model'],
      )!,
      filmSimulation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}film_simulation'],
      )!,
      grainEffect: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grain_effect'],
      )!,
      grainSize: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grain_size'],
      )!,
      colorChromeEffect: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_chrome_effect'],
      )!,
      colorChromeFxBlue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_chrome_fx_blue'],
      )!,
      whiteBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}white_balance'],
      )!,
      wbKelvin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wb_kelvin'],
      ),
      wbShiftR: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wb_shift_r'],
      )!,
      wbShiftB: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wb_shift_b'],
      )!,
      dynamicRange: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dynamic_range'],
      )!,
      dRangePriority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}d_range_priority'],
      )!,
      highlightTone: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}highlight_tone'],
      )!,
      shadowTone: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}shadow_tone'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      sharpness: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sharpness'],
      )!,
      highIsoNr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}high_iso_nr'],
      )!,
      clarity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}clarity'],
      ),
      portraitEnhancement: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portrait_enhancement'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $RecipesTable createAlias(String alias) {
    return $RecipesTable(attachedDatabase, alias);
  }
}

class Recipe extends DataClass implements Insertable<Recipe> {
  final int id;
  final String name;
  final String cameraModel;
  final String filmSimulation;
  final String grainEffect;
  final String grainSize;
  final String colorChromeEffect;
  final String colorChromeFxBlue;
  final String whiteBalance;
  final int? wbKelvin;
  final int wbShiftR;
  final int wbShiftB;
  final String dynamicRange;
  final String dRangePriority;
  final int highlightTone;
  final int shadowTone;
  final int color;
  final int sharpness;
  final int highIsoNr;
  final int? clarity;
  final String? portraitEnhancement;
  final String notes;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Recipe({
    required this.id,
    required this.name,
    required this.cameraModel,
    required this.filmSimulation,
    required this.grainEffect,
    required this.grainSize,
    required this.colorChromeEffect,
    required this.colorChromeFxBlue,
    required this.whiteBalance,
    this.wbKelvin,
    required this.wbShiftR,
    required this.wbShiftB,
    required this.dynamicRange,
    required this.dRangePriority,
    required this.highlightTone,
    required this.shadowTone,
    required this.color,
    required this.sharpness,
    required this.highIsoNr,
    this.clarity,
    this.portraitEnhancement,
    required this.notes,
    required this.isFavorite,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['camera_model'] = Variable<String>(cameraModel);
    map['film_simulation'] = Variable<String>(filmSimulation);
    map['grain_effect'] = Variable<String>(grainEffect);
    map['grain_size'] = Variable<String>(grainSize);
    map['color_chrome_effect'] = Variable<String>(colorChromeEffect);
    map['color_chrome_fx_blue'] = Variable<String>(colorChromeFxBlue);
    map['white_balance'] = Variable<String>(whiteBalance);
    if (!nullToAbsent || wbKelvin != null) {
      map['wb_kelvin'] = Variable<int>(wbKelvin);
    }
    map['wb_shift_r'] = Variable<int>(wbShiftR);
    map['wb_shift_b'] = Variable<int>(wbShiftB);
    map['dynamic_range'] = Variable<String>(dynamicRange);
    map['d_range_priority'] = Variable<String>(dRangePriority);
    map['highlight_tone'] = Variable<int>(highlightTone);
    map['shadow_tone'] = Variable<int>(shadowTone);
    map['color'] = Variable<int>(color);
    map['sharpness'] = Variable<int>(sharpness);
    map['high_iso_nr'] = Variable<int>(highIsoNr);
    if (!nullToAbsent || clarity != null) {
      map['clarity'] = Variable<int>(clarity);
    }
    if (!nullToAbsent || portraitEnhancement != null) {
      map['portrait_enhancement'] = Variable<String>(portraitEnhancement);
    }
    map['notes'] = Variable<String>(notes);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RecipesCompanion toCompanion(bool nullToAbsent) {
    return RecipesCompanion(
      id: Value(id),
      name: Value(name),
      cameraModel: Value(cameraModel),
      filmSimulation: Value(filmSimulation),
      grainEffect: Value(grainEffect),
      grainSize: Value(grainSize),
      colorChromeEffect: Value(colorChromeEffect),
      colorChromeFxBlue: Value(colorChromeFxBlue),
      whiteBalance: Value(whiteBalance),
      wbKelvin: wbKelvin == null && nullToAbsent
          ? const Value.absent()
          : Value(wbKelvin),
      wbShiftR: Value(wbShiftR),
      wbShiftB: Value(wbShiftB),
      dynamicRange: Value(dynamicRange),
      dRangePriority: Value(dRangePriority),
      highlightTone: Value(highlightTone),
      shadowTone: Value(shadowTone),
      color: Value(color),
      sharpness: Value(sharpness),
      highIsoNr: Value(highIsoNr),
      clarity: clarity == null && nullToAbsent
          ? const Value.absent()
          : Value(clarity),
      portraitEnhancement: portraitEnhancement == null && nullToAbsent
          ? const Value.absent()
          : Value(portraitEnhancement),
      notes: Value(notes),
      isFavorite: Value(isFavorite),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Recipe.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Recipe(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      cameraModel: serializer.fromJson<String>(json['cameraModel']),
      filmSimulation: serializer.fromJson<String>(json['filmSimulation']),
      grainEffect: serializer.fromJson<String>(json['grainEffect']),
      grainSize: serializer.fromJson<String>(json['grainSize']),
      colorChromeEffect: serializer.fromJson<String>(json['colorChromeEffect']),
      colorChromeFxBlue: serializer.fromJson<String>(json['colorChromeFxBlue']),
      whiteBalance: serializer.fromJson<String>(json['whiteBalance']),
      wbKelvin: serializer.fromJson<int?>(json['wbKelvin']),
      wbShiftR: serializer.fromJson<int>(json['wbShiftR']),
      wbShiftB: serializer.fromJson<int>(json['wbShiftB']),
      dynamicRange: serializer.fromJson<String>(json['dynamicRange']),
      dRangePriority: serializer.fromJson<String>(json['dRangePriority']),
      highlightTone: serializer.fromJson<int>(json['highlightTone']),
      shadowTone: serializer.fromJson<int>(json['shadowTone']),
      color: serializer.fromJson<int>(json['color']),
      sharpness: serializer.fromJson<int>(json['sharpness']),
      highIsoNr: serializer.fromJson<int>(json['highIsoNr']),
      clarity: serializer.fromJson<int?>(json['clarity']),
      portraitEnhancement: serializer.fromJson<String?>(
        json['portraitEnhancement'],
      ),
      notes: serializer.fromJson<String>(json['notes']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'cameraModel': serializer.toJson<String>(cameraModel),
      'filmSimulation': serializer.toJson<String>(filmSimulation),
      'grainEffect': serializer.toJson<String>(grainEffect),
      'grainSize': serializer.toJson<String>(grainSize),
      'colorChromeEffect': serializer.toJson<String>(colorChromeEffect),
      'colorChromeFxBlue': serializer.toJson<String>(colorChromeFxBlue),
      'whiteBalance': serializer.toJson<String>(whiteBalance),
      'wbKelvin': serializer.toJson<int?>(wbKelvin),
      'wbShiftR': serializer.toJson<int>(wbShiftR),
      'wbShiftB': serializer.toJson<int>(wbShiftB),
      'dynamicRange': serializer.toJson<String>(dynamicRange),
      'dRangePriority': serializer.toJson<String>(dRangePriority),
      'highlightTone': serializer.toJson<int>(highlightTone),
      'shadowTone': serializer.toJson<int>(shadowTone),
      'color': serializer.toJson<int>(color),
      'sharpness': serializer.toJson<int>(sharpness),
      'highIsoNr': serializer.toJson<int>(highIsoNr),
      'clarity': serializer.toJson<int?>(clarity),
      'portraitEnhancement': serializer.toJson<String?>(portraitEnhancement),
      'notes': serializer.toJson<String>(notes),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Recipe copyWith({
    int? id,
    String? name,
    String? cameraModel,
    String? filmSimulation,
    String? grainEffect,
    String? grainSize,
    String? colorChromeEffect,
    String? colorChromeFxBlue,
    String? whiteBalance,
    Value<int?> wbKelvin = const Value.absent(),
    int? wbShiftR,
    int? wbShiftB,
    String? dynamicRange,
    String? dRangePriority,
    int? highlightTone,
    int? shadowTone,
    int? color,
    int? sharpness,
    int? highIsoNr,
    Value<int?> clarity = const Value.absent(),
    Value<String?> portraitEnhancement = const Value.absent(),
    String? notes,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Recipe(
    id: id ?? this.id,
    name: name ?? this.name,
    cameraModel: cameraModel ?? this.cameraModel,
    filmSimulation: filmSimulation ?? this.filmSimulation,
    grainEffect: grainEffect ?? this.grainEffect,
    grainSize: grainSize ?? this.grainSize,
    colorChromeEffect: colorChromeEffect ?? this.colorChromeEffect,
    colorChromeFxBlue: colorChromeFxBlue ?? this.colorChromeFxBlue,
    whiteBalance: whiteBalance ?? this.whiteBalance,
    wbKelvin: wbKelvin.present ? wbKelvin.value : this.wbKelvin,
    wbShiftR: wbShiftR ?? this.wbShiftR,
    wbShiftB: wbShiftB ?? this.wbShiftB,
    dynamicRange: dynamicRange ?? this.dynamicRange,
    dRangePriority: dRangePriority ?? this.dRangePriority,
    highlightTone: highlightTone ?? this.highlightTone,
    shadowTone: shadowTone ?? this.shadowTone,
    color: color ?? this.color,
    sharpness: sharpness ?? this.sharpness,
    highIsoNr: highIsoNr ?? this.highIsoNr,
    clarity: clarity.present ? clarity.value : this.clarity,
    portraitEnhancement: portraitEnhancement.present
        ? portraitEnhancement.value
        : this.portraitEnhancement,
    notes: notes ?? this.notes,
    isFavorite: isFavorite ?? this.isFavorite,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Recipe copyWithCompanion(RecipesCompanion data) {
    return Recipe(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      cameraModel: data.cameraModel.present
          ? data.cameraModel.value
          : this.cameraModel,
      filmSimulation: data.filmSimulation.present
          ? data.filmSimulation.value
          : this.filmSimulation,
      grainEffect: data.grainEffect.present
          ? data.grainEffect.value
          : this.grainEffect,
      grainSize: data.grainSize.present ? data.grainSize.value : this.grainSize,
      colorChromeEffect: data.colorChromeEffect.present
          ? data.colorChromeEffect.value
          : this.colorChromeEffect,
      colorChromeFxBlue: data.colorChromeFxBlue.present
          ? data.colorChromeFxBlue.value
          : this.colorChromeFxBlue,
      whiteBalance: data.whiteBalance.present
          ? data.whiteBalance.value
          : this.whiteBalance,
      wbKelvin: data.wbKelvin.present ? data.wbKelvin.value : this.wbKelvin,
      wbShiftR: data.wbShiftR.present ? data.wbShiftR.value : this.wbShiftR,
      wbShiftB: data.wbShiftB.present ? data.wbShiftB.value : this.wbShiftB,
      dynamicRange: data.dynamicRange.present
          ? data.dynamicRange.value
          : this.dynamicRange,
      dRangePriority: data.dRangePriority.present
          ? data.dRangePriority.value
          : this.dRangePriority,
      highlightTone: data.highlightTone.present
          ? data.highlightTone.value
          : this.highlightTone,
      shadowTone: data.shadowTone.present
          ? data.shadowTone.value
          : this.shadowTone,
      color: data.color.present ? data.color.value : this.color,
      sharpness: data.sharpness.present ? data.sharpness.value : this.sharpness,
      highIsoNr: data.highIsoNr.present ? data.highIsoNr.value : this.highIsoNr,
      clarity: data.clarity.present ? data.clarity.value : this.clarity,
      portraitEnhancement: data.portraitEnhancement.present
          ? data.portraitEnhancement.value
          : this.portraitEnhancement,
      notes: data.notes.present ? data.notes.value : this.notes,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Recipe(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('cameraModel: $cameraModel, ')
          ..write('filmSimulation: $filmSimulation, ')
          ..write('grainEffect: $grainEffect, ')
          ..write('grainSize: $grainSize, ')
          ..write('colorChromeEffect: $colorChromeEffect, ')
          ..write('colorChromeFxBlue: $colorChromeFxBlue, ')
          ..write('whiteBalance: $whiteBalance, ')
          ..write('wbKelvin: $wbKelvin, ')
          ..write('wbShiftR: $wbShiftR, ')
          ..write('wbShiftB: $wbShiftB, ')
          ..write('dynamicRange: $dynamicRange, ')
          ..write('dRangePriority: $dRangePriority, ')
          ..write('highlightTone: $highlightTone, ')
          ..write('shadowTone: $shadowTone, ')
          ..write('color: $color, ')
          ..write('sharpness: $sharpness, ')
          ..write('highIsoNr: $highIsoNr, ')
          ..write('clarity: $clarity, ')
          ..write('portraitEnhancement: $portraitEnhancement, ')
          ..write('notes: $notes, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    cameraModel,
    filmSimulation,
    grainEffect,
    grainSize,
    colorChromeEffect,
    colorChromeFxBlue,
    whiteBalance,
    wbKelvin,
    wbShiftR,
    wbShiftB,
    dynamicRange,
    dRangePriority,
    highlightTone,
    shadowTone,
    color,
    sharpness,
    highIsoNr,
    clarity,
    portraitEnhancement,
    notes,
    isFavorite,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Recipe &&
          other.id == this.id &&
          other.name == this.name &&
          other.cameraModel == this.cameraModel &&
          other.filmSimulation == this.filmSimulation &&
          other.grainEffect == this.grainEffect &&
          other.grainSize == this.grainSize &&
          other.colorChromeEffect == this.colorChromeEffect &&
          other.colorChromeFxBlue == this.colorChromeFxBlue &&
          other.whiteBalance == this.whiteBalance &&
          other.wbKelvin == this.wbKelvin &&
          other.wbShiftR == this.wbShiftR &&
          other.wbShiftB == this.wbShiftB &&
          other.dynamicRange == this.dynamicRange &&
          other.dRangePriority == this.dRangePriority &&
          other.highlightTone == this.highlightTone &&
          other.shadowTone == this.shadowTone &&
          other.color == this.color &&
          other.sharpness == this.sharpness &&
          other.highIsoNr == this.highIsoNr &&
          other.clarity == this.clarity &&
          other.portraitEnhancement == this.portraitEnhancement &&
          other.notes == this.notes &&
          other.isFavorite == this.isFavorite &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RecipesCompanion extends UpdateCompanion<Recipe> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> cameraModel;
  final Value<String> filmSimulation;
  final Value<String> grainEffect;
  final Value<String> grainSize;
  final Value<String> colorChromeEffect;
  final Value<String> colorChromeFxBlue;
  final Value<String> whiteBalance;
  final Value<int?> wbKelvin;
  final Value<int> wbShiftR;
  final Value<int> wbShiftB;
  final Value<String> dynamicRange;
  final Value<String> dRangePriority;
  final Value<int> highlightTone;
  final Value<int> shadowTone;
  final Value<int> color;
  final Value<int> sharpness;
  final Value<int> highIsoNr;
  final Value<int?> clarity;
  final Value<String?> portraitEnhancement;
  final Value<String> notes;
  final Value<bool> isFavorite;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const RecipesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.cameraModel = const Value.absent(),
    this.filmSimulation = const Value.absent(),
    this.grainEffect = const Value.absent(),
    this.grainSize = const Value.absent(),
    this.colorChromeEffect = const Value.absent(),
    this.colorChromeFxBlue = const Value.absent(),
    this.whiteBalance = const Value.absent(),
    this.wbKelvin = const Value.absent(),
    this.wbShiftR = const Value.absent(),
    this.wbShiftB = const Value.absent(),
    this.dynamicRange = const Value.absent(),
    this.dRangePriority = const Value.absent(),
    this.highlightTone = const Value.absent(),
    this.shadowTone = const Value.absent(),
    this.color = const Value.absent(),
    this.sharpness = const Value.absent(),
    this.highIsoNr = const Value.absent(),
    this.clarity = const Value.absent(),
    this.portraitEnhancement = const Value.absent(),
    this.notes = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RecipesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.cameraModel = const Value.absent(),
    this.filmSimulation = const Value.absent(),
    this.grainEffect = const Value.absent(),
    this.grainSize = const Value.absent(),
    this.colorChromeEffect = const Value.absent(),
    this.colorChromeFxBlue = const Value.absent(),
    this.whiteBalance = const Value.absent(),
    this.wbKelvin = const Value.absent(),
    this.wbShiftR = const Value.absent(),
    this.wbShiftB = const Value.absent(),
    this.dynamicRange = const Value.absent(),
    this.dRangePriority = const Value.absent(),
    this.highlightTone = const Value.absent(),
    this.shadowTone = const Value.absent(),
    this.color = const Value.absent(),
    this.sharpness = const Value.absent(),
    this.highIsoNr = const Value.absent(),
    this.clarity = const Value.absent(),
    this.portraitEnhancement = const Value.absent(),
    this.notes = const Value.absent(),
    this.isFavorite = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Recipe> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? cameraModel,
    Expression<String>? filmSimulation,
    Expression<String>? grainEffect,
    Expression<String>? grainSize,
    Expression<String>? colorChromeEffect,
    Expression<String>? colorChromeFxBlue,
    Expression<String>? whiteBalance,
    Expression<int>? wbKelvin,
    Expression<int>? wbShiftR,
    Expression<int>? wbShiftB,
    Expression<String>? dynamicRange,
    Expression<String>? dRangePriority,
    Expression<int>? highlightTone,
    Expression<int>? shadowTone,
    Expression<int>? color,
    Expression<int>? sharpness,
    Expression<int>? highIsoNr,
    Expression<int>? clarity,
    Expression<String>? portraitEnhancement,
    Expression<String>? notes,
    Expression<bool>? isFavorite,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (cameraModel != null) 'camera_model': cameraModel,
      if (filmSimulation != null) 'film_simulation': filmSimulation,
      if (grainEffect != null) 'grain_effect': grainEffect,
      if (grainSize != null) 'grain_size': grainSize,
      if (colorChromeEffect != null) 'color_chrome_effect': colorChromeEffect,
      if (colorChromeFxBlue != null) 'color_chrome_fx_blue': colorChromeFxBlue,
      if (whiteBalance != null) 'white_balance': whiteBalance,
      if (wbKelvin != null) 'wb_kelvin': wbKelvin,
      if (wbShiftR != null) 'wb_shift_r': wbShiftR,
      if (wbShiftB != null) 'wb_shift_b': wbShiftB,
      if (dynamicRange != null) 'dynamic_range': dynamicRange,
      if (dRangePriority != null) 'd_range_priority': dRangePriority,
      if (highlightTone != null) 'highlight_tone': highlightTone,
      if (shadowTone != null) 'shadow_tone': shadowTone,
      if (color != null) 'color': color,
      if (sharpness != null) 'sharpness': sharpness,
      if (highIsoNr != null) 'high_iso_nr': highIsoNr,
      if (clarity != null) 'clarity': clarity,
      if (portraitEnhancement != null)
        'portrait_enhancement': portraitEnhancement,
      if (notes != null) 'notes': notes,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RecipesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? cameraModel,
    Value<String>? filmSimulation,
    Value<String>? grainEffect,
    Value<String>? grainSize,
    Value<String>? colorChromeEffect,
    Value<String>? colorChromeFxBlue,
    Value<String>? whiteBalance,
    Value<int?>? wbKelvin,
    Value<int>? wbShiftR,
    Value<int>? wbShiftB,
    Value<String>? dynamicRange,
    Value<String>? dRangePriority,
    Value<int>? highlightTone,
    Value<int>? shadowTone,
    Value<int>? color,
    Value<int>? sharpness,
    Value<int>? highIsoNr,
    Value<int?>? clarity,
    Value<String?>? portraitEnhancement,
    Value<String>? notes,
    Value<bool>? isFavorite,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return RecipesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      cameraModel: cameraModel ?? this.cameraModel,
      filmSimulation: filmSimulation ?? this.filmSimulation,
      grainEffect: grainEffect ?? this.grainEffect,
      grainSize: grainSize ?? this.grainSize,
      colorChromeEffect: colorChromeEffect ?? this.colorChromeEffect,
      colorChromeFxBlue: colorChromeFxBlue ?? this.colorChromeFxBlue,
      whiteBalance: whiteBalance ?? this.whiteBalance,
      wbKelvin: wbKelvin ?? this.wbKelvin,
      wbShiftR: wbShiftR ?? this.wbShiftR,
      wbShiftB: wbShiftB ?? this.wbShiftB,
      dynamicRange: dynamicRange ?? this.dynamicRange,
      dRangePriority: dRangePriority ?? this.dRangePriority,
      highlightTone: highlightTone ?? this.highlightTone,
      shadowTone: shadowTone ?? this.shadowTone,
      color: color ?? this.color,
      sharpness: sharpness ?? this.sharpness,
      highIsoNr: highIsoNr ?? this.highIsoNr,
      clarity: clarity ?? this.clarity,
      portraitEnhancement: portraitEnhancement ?? this.portraitEnhancement,
      notes: notes ?? this.notes,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (cameraModel.present) {
      map['camera_model'] = Variable<String>(cameraModel.value);
    }
    if (filmSimulation.present) {
      map['film_simulation'] = Variable<String>(filmSimulation.value);
    }
    if (grainEffect.present) {
      map['grain_effect'] = Variable<String>(grainEffect.value);
    }
    if (grainSize.present) {
      map['grain_size'] = Variable<String>(grainSize.value);
    }
    if (colorChromeEffect.present) {
      map['color_chrome_effect'] = Variable<String>(colorChromeEffect.value);
    }
    if (colorChromeFxBlue.present) {
      map['color_chrome_fx_blue'] = Variable<String>(colorChromeFxBlue.value);
    }
    if (whiteBalance.present) {
      map['white_balance'] = Variable<String>(whiteBalance.value);
    }
    if (wbKelvin.present) {
      map['wb_kelvin'] = Variable<int>(wbKelvin.value);
    }
    if (wbShiftR.present) {
      map['wb_shift_r'] = Variable<int>(wbShiftR.value);
    }
    if (wbShiftB.present) {
      map['wb_shift_b'] = Variable<int>(wbShiftB.value);
    }
    if (dynamicRange.present) {
      map['dynamic_range'] = Variable<String>(dynamicRange.value);
    }
    if (dRangePriority.present) {
      map['d_range_priority'] = Variable<String>(dRangePriority.value);
    }
    if (highlightTone.present) {
      map['highlight_tone'] = Variable<int>(highlightTone.value);
    }
    if (shadowTone.present) {
      map['shadow_tone'] = Variable<int>(shadowTone.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (sharpness.present) {
      map['sharpness'] = Variable<int>(sharpness.value);
    }
    if (highIsoNr.present) {
      map['high_iso_nr'] = Variable<int>(highIsoNr.value);
    }
    if (clarity.present) {
      map['clarity'] = Variable<int>(clarity.value);
    }
    if (portraitEnhancement.present) {
      map['portrait_enhancement'] = Variable<String>(portraitEnhancement.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('cameraModel: $cameraModel, ')
          ..write('filmSimulation: $filmSimulation, ')
          ..write('grainEffect: $grainEffect, ')
          ..write('grainSize: $grainSize, ')
          ..write('colorChromeEffect: $colorChromeEffect, ')
          ..write('colorChromeFxBlue: $colorChromeFxBlue, ')
          ..write('whiteBalance: $whiteBalance, ')
          ..write('wbKelvin: $wbKelvin, ')
          ..write('wbShiftR: $wbShiftR, ')
          ..write('wbShiftB: $wbShiftB, ')
          ..write('dynamicRange: $dynamicRange, ')
          ..write('dRangePriority: $dRangePriority, ')
          ..write('highlightTone: $highlightTone, ')
          ..write('shadowTone: $shadowTone, ')
          ..write('color: $color, ')
          ..write('sharpness: $sharpness, ')
          ..write('highIsoNr: $highIsoNr, ')
          ..write('clarity: $clarity, ')
          ..write('portraitEnhancement: $portraitEnhancement, ')
          ..write('notes: $notes, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TagCategoriesTable extends TagCategories
    with TableInfo<$TagCategoriesTable, TagCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameZhMeta = const VerificationMeta('nameZh');
  @override
  late final GeneratedColumn<String> nameZh = GeneratedColumn<String>(
    'name_zh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, nameZh, nameEn, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tag_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<TagCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name_zh')) {
      context.handle(
        _nameZhMeta,
        nameZh.isAcceptableOrUnknown(data['name_zh']!, _nameZhMeta),
      );
    } else if (isInserting) {
      context.missing(_nameZhMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TagCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TagCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameZh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_zh'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $TagCategoriesTable createAlias(String alias) {
    return $TagCategoriesTable(attachedDatabase, alias);
  }
}

class TagCategory extends DataClass implements Insertable<TagCategory> {
  final int id;
  final String nameZh;
  final String nameEn;
  final int sortOrder;
  const TagCategory({
    required this.id,
    required this.nameZh,
    required this.nameEn,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name_zh'] = Variable<String>(nameZh);
    map['name_en'] = Variable<String>(nameEn);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  TagCategoriesCompanion toCompanion(bool nullToAbsent) {
    return TagCategoriesCompanion(
      id: Value(id),
      nameZh: Value(nameZh),
      nameEn: Value(nameEn),
      sortOrder: Value(sortOrder),
    );
  }

  factory TagCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TagCategory(
      id: serializer.fromJson<int>(json['id']),
      nameZh: serializer.fromJson<String>(json['nameZh']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameZh': serializer.toJson<String>(nameZh),
      'nameEn': serializer.toJson<String>(nameEn),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  TagCategory copyWith({
    int? id,
    String? nameZh,
    String? nameEn,
    int? sortOrder,
  }) => TagCategory(
    id: id ?? this.id,
    nameZh: nameZh ?? this.nameZh,
    nameEn: nameEn ?? this.nameEn,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  TagCategory copyWithCompanion(TagCategoriesCompanion data) {
    return TagCategory(
      id: data.id.present ? data.id.value : this.id,
      nameZh: data.nameZh.present ? data.nameZh.value : this.nameZh,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TagCategory(')
          ..write('id: $id, ')
          ..write('nameZh: $nameZh, ')
          ..write('nameEn: $nameEn, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nameZh, nameEn, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TagCategory &&
          other.id == this.id &&
          other.nameZh == this.nameZh &&
          other.nameEn == this.nameEn &&
          other.sortOrder == this.sortOrder);
}

class TagCategoriesCompanion extends UpdateCompanion<TagCategory> {
  final Value<int> id;
  final Value<String> nameZh;
  final Value<String> nameEn;
  final Value<int> sortOrder;
  const TagCategoriesCompanion({
    this.id = const Value.absent(),
    this.nameZh = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  TagCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String nameZh,
    required String nameEn,
    this.sortOrder = const Value.absent(),
  }) : nameZh = Value(nameZh),
       nameEn = Value(nameEn);
  static Insertable<TagCategory> custom({
    Expression<int>? id,
    Expression<String>? nameZh,
    Expression<String>? nameEn,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameZh != null) 'name_zh': nameZh,
      if (nameEn != null) 'name_en': nameEn,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  TagCategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? nameZh,
    Value<String>? nameEn,
    Value<int>? sortOrder,
  }) {
    return TagCategoriesCompanion(
      id: id ?? this.id,
      nameZh: nameZh ?? this.nameZh,
      nameEn: nameEn ?? this.nameEn,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameZh.present) {
      map['name_zh'] = Variable<String>(nameZh.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('nameZh: $nameZh, ')
          ..write('nameEn: $nameEn, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $TagsTable extends Tags with TableInfo<$TagsTable, Tag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tag_categories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameZhMeta = const VerificationMeta('nameZh');
  @override
  late final GeneratedColumn<String> nameZh = GeneratedColumn<String>(
    'name_zh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    nameZh,
    nameEn,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<Tag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('name_zh')) {
      context.handle(
        _nameZhMeta,
        nameZh.isAcceptableOrUnknown(data['name_zh']!, _nameZhMeta),
      );
    } else if (isInserting) {
      context.missing(_nameZhMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Tag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      nameZh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_zh'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }
}

class Tag extends DataClass implements Insertable<Tag> {
  final int id;
  final int categoryId;
  final String nameZh;
  final String nameEn;
  final int sortOrder;
  const Tag({
    required this.id,
    required this.categoryId,
    required this.nameZh,
    required this.nameEn,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category_id'] = Variable<int>(categoryId);
    map['name_zh'] = Variable<String>(nameZh);
    map['name_en'] = Variable<String>(nameEn);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  TagsCompanion toCompanion(bool nullToAbsent) {
    return TagsCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      nameZh: Value(nameZh),
      nameEn: Value(nameEn),
      sortOrder: Value(sortOrder),
    );
  }

  factory Tag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tag(
      id: serializer.fromJson<int>(json['id']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      nameZh: serializer.fromJson<String>(json['nameZh']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoryId': serializer.toJson<int>(categoryId),
      'nameZh': serializer.toJson<String>(nameZh),
      'nameEn': serializer.toJson<String>(nameEn),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  Tag copyWith({
    int? id,
    int? categoryId,
    String? nameZh,
    String? nameEn,
    int? sortOrder,
  }) => Tag(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    nameZh: nameZh ?? this.nameZh,
    nameEn: nameEn ?? this.nameEn,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  Tag copyWithCompanion(TagsCompanion data) {
    return Tag(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      nameZh: data.nameZh.present ? data.nameZh.value : this.nameZh,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tag(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('nameZh: $nameZh, ')
          ..write('nameEn: $nameEn, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, categoryId, nameZh, nameEn, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tag &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.nameZh == this.nameZh &&
          other.nameEn == this.nameEn &&
          other.sortOrder == this.sortOrder);
}

class TagsCompanion extends UpdateCompanion<Tag> {
  final Value<int> id;
  final Value<int> categoryId;
  final Value<String> nameZh;
  final Value<String> nameEn;
  final Value<int> sortOrder;
  const TagsCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.nameZh = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  TagsCompanion.insert({
    this.id = const Value.absent(),
    required int categoryId,
    required String nameZh,
    required String nameEn,
    this.sortOrder = const Value.absent(),
  }) : categoryId = Value(categoryId),
       nameZh = Value(nameZh),
       nameEn = Value(nameEn);
  static Insertable<Tag> custom({
    Expression<int>? id,
    Expression<int>? categoryId,
    Expression<String>? nameZh,
    Expression<String>? nameEn,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (nameZh != null) 'name_zh': nameZh,
      if (nameEn != null) 'name_en': nameEn,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  TagsCompanion copyWith({
    Value<int>? id,
    Value<int>? categoryId,
    Value<String>? nameZh,
    Value<String>? nameEn,
    Value<int>? sortOrder,
  }) {
    return TagsCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      nameZh: nameZh ?? this.nameZh,
      nameEn: nameEn ?? this.nameEn,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (nameZh.present) {
      map['name_zh'] = Variable<String>(nameZh.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('nameZh: $nameZh, ')
          ..write('nameEn: $nameEn, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $RecipeTagsTable extends RecipeTags
    with TableInfo<$RecipeTagsTable, RecipeTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<int> tagId = GeneratedColumn<int>(
    'tag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tags (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [recipeId, tagId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeTag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('tag_id')) {
      context.handle(
        _tagIdMeta,
        tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {recipeId, tagId};
  @override
  RecipeTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeTag(
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recipe_id'],
      )!,
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tag_id'],
      )!,
    );
  }

  @override
  $RecipeTagsTable createAlias(String alias) {
    return $RecipeTagsTable(attachedDatabase, alias);
  }
}

class RecipeTag extends DataClass implements Insertable<RecipeTag> {
  final int recipeId;
  final int tagId;
  const RecipeTag({required this.recipeId, required this.tagId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['recipe_id'] = Variable<int>(recipeId);
    map['tag_id'] = Variable<int>(tagId);
    return map;
  }

  RecipeTagsCompanion toCompanion(bool nullToAbsent) {
    return RecipeTagsCompanion(recipeId: Value(recipeId), tagId: Value(tagId));
  }

  factory RecipeTag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeTag(
      recipeId: serializer.fromJson<int>(json['recipeId']),
      tagId: serializer.fromJson<int>(json['tagId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'recipeId': serializer.toJson<int>(recipeId),
      'tagId': serializer.toJson<int>(tagId),
    };
  }

  RecipeTag copyWith({int? recipeId, int? tagId}) => RecipeTag(
    recipeId: recipeId ?? this.recipeId,
    tagId: tagId ?? this.tagId,
  );
  RecipeTag copyWithCompanion(RecipeTagsCompanion data) {
    return RecipeTag(
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeTag(')
          ..write('recipeId: $recipeId, ')
          ..write('tagId: $tagId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(recipeId, tagId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeTag &&
          other.recipeId == this.recipeId &&
          other.tagId == this.tagId);
}

class RecipeTagsCompanion extends UpdateCompanion<RecipeTag> {
  final Value<int> recipeId;
  final Value<int> tagId;
  final Value<int> rowid;
  const RecipeTagsCompanion({
    this.recipeId = const Value.absent(),
    this.tagId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipeTagsCompanion.insert({
    required int recipeId,
    required int tagId,
    this.rowid = const Value.absent(),
  }) : recipeId = Value(recipeId),
       tagId = Value(tagId);
  static Insertable<RecipeTag> custom({
    Expression<int>? recipeId,
    Expression<int>? tagId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (recipeId != null) 'recipe_id': recipeId,
      if (tagId != null) 'tag_id': tagId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipeTagsCompanion copyWith({
    Value<int>? recipeId,
    Value<int>? tagId,
    Value<int>? rowid,
  }) {
    return RecipeTagsCompanion(
      recipeId: recipeId ?? this.recipeId,
      tagId: tagId ?? this.tagId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<int>(tagId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeTagsCompanion(')
          ..write('recipeId: $recipeId, ')
          ..write('tagId: $tagId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RecipesTable recipes = $RecipesTable(this);
  late final $TagCategoriesTable tagCategories = $TagCategoriesTable(this);
  late final $TagsTable tags = $TagsTable(this);
  late final $RecipeTagsTable recipeTags = $RecipeTagsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    recipes,
    tagCategories,
    tags,
    recipeTags,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tag_categories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recipe_tags', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tags',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recipe_tags', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$RecipesTableCreateCompanionBuilder =
    RecipesCompanion Function({
      Value<int> id,
      required String name,
      Value<String> cameraModel,
      Value<String> filmSimulation,
      Value<String> grainEffect,
      Value<String> grainSize,
      Value<String> colorChromeEffect,
      Value<String> colorChromeFxBlue,
      Value<String> whiteBalance,
      Value<int?> wbKelvin,
      Value<int> wbShiftR,
      Value<int> wbShiftB,
      Value<String> dynamicRange,
      Value<String> dRangePriority,
      Value<int> highlightTone,
      Value<int> shadowTone,
      Value<int> color,
      Value<int> sharpness,
      Value<int> highIsoNr,
      Value<int?> clarity,
      Value<String?> portraitEnhancement,
      Value<String> notes,
      Value<bool> isFavorite,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$RecipesTableUpdateCompanionBuilder =
    RecipesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> cameraModel,
      Value<String> filmSimulation,
      Value<String> grainEffect,
      Value<String> grainSize,
      Value<String> colorChromeEffect,
      Value<String> colorChromeFxBlue,
      Value<String> whiteBalance,
      Value<int?> wbKelvin,
      Value<int> wbShiftR,
      Value<int> wbShiftB,
      Value<String> dynamicRange,
      Value<String> dRangePriority,
      Value<int> highlightTone,
      Value<int> shadowTone,
      Value<int> color,
      Value<int> sharpness,
      Value<int> highIsoNr,
      Value<int?> clarity,
      Value<String?> portraitEnhancement,
      Value<String> notes,
      Value<bool> isFavorite,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$RecipesTableReferences
    extends BaseReferences<_$AppDatabase, $RecipesTable, Recipe> {
  $$RecipesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RecipeTagsTable, List<RecipeTag>>
  _recipeTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recipeTags,
    aliasName: $_aliasNameGenerator(db.recipes.id, db.recipeTags.recipeId),
  );

  $$RecipeTagsTableProcessedTableManager get recipeTagsRefs {
    final manager = $$RecipeTagsTableTableManager(
      $_db,
      $_db.recipeTags,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recipeTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RecipesTableFilterComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cameraModel => $composableBuilder(
    column: $table.cameraModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filmSimulation => $composableBuilder(
    column: $table.filmSimulation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grainEffect => $composableBuilder(
    column: $table.grainEffect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grainSize => $composableBuilder(
    column: $table.grainSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorChromeEffect => $composableBuilder(
    column: $table.colorChromeEffect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorChromeFxBlue => $composableBuilder(
    column: $table.colorChromeFxBlue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get whiteBalance => $composableBuilder(
    column: $table.whiteBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wbKelvin => $composableBuilder(
    column: $table.wbKelvin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wbShiftR => $composableBuilder(
    column: $table.wbShiftR,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wbShiftB => $composableBuilder(
    column: $table.wbShiftB,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dynamicRange => $composableBuilder(
    column: $table.dynamicRange,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dRangePriority => $composableBuilder(
    column: $table.dRangePriority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get highlightTone => $composableBuilder(
    column: $table.highlightTone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shadowTone => $composableBuilder(
    column: $table.shadowTone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sharpness => $composableBuilder(
    column: $table.sharpness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get highIsoNr => $composableBuilder(
    column: $table.highIsoNr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get clarity => $composableBuilder(
    column: $table.clarity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portraitEnhancement => $composableBuilder(
    column: $table.portraitEnhancement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> recipeTagsRefs(
    Expression<bool> Function($$RecipeTagsTableFilterComposer f) f,
  ) {
    final $$RecipeTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeTags,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeTagsTableFilterComposer(
            $db: $db,
            $table: $db.recipeTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cameraModel => $composableBuilder(
    column: $table.cameraModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filmSimulation => $composableBuilder(
    column: $table.filmSimulation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grainEffect => $composableBuilder(
    column: $table.grainEffect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grainSize => $composableBuilder(
    column: $table.grainSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorChromeEffect => $composableBuilder(
    column: $table.colorChromeEffect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorChromeFxBlue => $composableBuilder(
    column: $table.colorChromeFxBlue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get whiteBalance => $composableBuilder(
    column: $table.whiteBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wbKelvin => $composableBuilder(
    column: $table.wbKelvin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wbShiftR => $composableBuilder(
    column: $table.wbShiftR,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wbShiftB => $composableBuilder(
    column: $table.wbShiftB,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dynamicRange => $composableBuilder(
    column: $table.dynamicRange,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dRangePriority => $composableBuilder(
    column: $table.dRangePriority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get highlightTone => $composableBuilder(
    column: $table.highlightTone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shadowTone => $composableBuilder(
    column: $table.shadowTone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sharpness => $composableBuilder(
    column: $table.sharpness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get highIsoNr => $composableBuilder(
    column: $table.highIsoNr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get clarity => $composableBuilder(
    column: $table.clarity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portraitEnhancement => $composableBuilder(
    column: $table.portraitEnhancement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecipesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get cameraModel => $composableBuilder(
    column: $table.cameraModel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get filmSimulation => $composableBuilder(
    column: $table.filmSimulation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get grainEffect => $composableBuilder(
    column: $table.grainEffect,
    builder: (column) => column,
  );

  GeneratedColumn<String> get grainSize =>
      $composableBuilder(column: $table.grainSize, builder: (column) => column);

  GeneratedColumn<String> get colorChromeEffect => $composableBuilder(
    column: $table.colorChromeEffect,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorChromeFxBlue => $composableBuilder(
    column: $table.colorChromeFxBlue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get whiteBalance => $composableBuilder(
    column: $table.whiteBalance,
    builder: (column) => column,
  );

  GeneratedColumn<int> get wbKelvin =>
      $composableBuilder(column: $table.wbKelvin, builder: (column) => column);

  GeneratedColumn<int> get wbShiftR =>
      $composableBuilder(column: $table.wbShiftR, builder: (column) => column);

  GeneratedColumn<int> get wbShiftB =>
      $composableBuilder(column: $table.wbShiftB, builder: (column) => column);

  GeneratedColumn<String> get dynamicRange => $composableBuilder(
    column: $table.dynamicRange,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dRangePriority => $composableBuilder(
    column: $table.dRangePriority,
    builder: (column) => column,
  );

  GeneratedColumn<int> get highlightTone => $composableBuilder(
    column: $table.highlightTone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get shadowTone => $composableBuilder(
    column: $table.shadowTone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<int> get sharpness =>
      $composableBuilder(column: $table.sharpness, builder: (column) => column);

  GeneratedColumn<int> get highIsoNr =>
      $composableBuilder(column: $table.highIsoNr, builder: (column) => column);

  GeneratedColumn<int> get clarity =>
      $composableBuilder(column: $table.clarity, builder: (column) => column);

  GeneratedColumn<String> get portraitEnhancement => $composableBuilder(
    column: $table.portraitEnhancement,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> recipeTagsRefs<T extends Object>(
    Expression<T> Function($$RecipeTagsTableAnnotationComposer a) f,
  ) {
    final $$RecipeTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeTags,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.recipeTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipesTable,
          Recipe,
          $$RecipesTableFilterComposer,
          $$RecipesTableOrderingComposer,
          $$RecipesTableAnnotationComposer,
          $$RecipesTableCreateCompanionBuilder,
          $$RecipesTableUpdateCompanionBuilder,
          (Recipe, $$RecipesTableReferences),
          Recipe,
          PrefetchHooks Function({bool recipeTagsRefs})
        > {
  $$RecipesTableTableManager(_$AppDatabase db, $RecipesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> cameraModel = const Value.absent(),
                Value<String> filmSimulation = const Value.absent(),
                Value<String> grainEffect = const Value.absent(),
                Value<String> grainSize = const Value.absent(),
                Value<String> colorChromeEffect = const Value.absent(),
                Value<String> colorChromeFxBlue = const Value.absent(),
                Value<String> whiteBalance = const Value.absent(),
                Value<int?> wbKelvin = const Value.absent(),
                Value<int> wbShiftR = const Value.absent(),
                Value<int> wbShiftB = const Value.absent(),
                Value<String> dynamicRange = const Value.absent(),
                Value<String> dRangePriority = const Value.absent(),
                Value<int> highlightTone = const Value.absent(),
                Value<int> shadowTone = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<int> sharpness = const Value.absent(),
                Value<int> highIsoNr = const Value.absent(),
                Value<int?> clarity = const Value.absent(),
                Value<String?> portraitEnhancement = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => RecipesCompanion(
                id: id,
                name: name,
                cameraModel: cameraModel,
                filmSimulation: filmSimulation,
                grainEffect: grainEffect,
                grainSize: grainSize,
                colorChromeEffect: colorChromeEffect,
                colorChromeFxBlue: colorChromeFxBlue,
                whiteBalance: whiteBalance,
                wbKelvin: wbKelvin,
                wbShiftR: wbShiftR,
                wbShiftB: wbShiftB,
                dynamicRange: dynamicRange,
                dRangePriority: dRangePriority,
                highlightTone: highlightTone,
                shadowTone: shadowTone,
                color: color,
                sharpness: sharpness,
                highIsoNr: highIsoNr,
                clarity: clarity,
                portraitEnhancement: portraitEnhancement,
                notes: notes,
                isFavorite: isFavorite,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> cameraModel = const Value.absent(),
                Value<String> filmSimulation = const Value.absent(),
                Value<String> grainEffect = const Value.absent(),
                Value<String> grainSize = const Value.absent(),
                Value<String> colorChromeEffect = const Value.absent(),
                Value<String> colorChromeFxBlue = const Value.absent(),
                Value<String> whiteBalance = const Value.absent(),
                Value<int?> wbKelvin = const Value.absent(),
                Value<int> wbShiftR = const Value.absent(),
                Value<int> wbShiftB = const Value.absent(),
                Value<String> dynamicRange = const Value.absent(),
                Value<String> dRangePriority = const Value.absent(),
                Value<int> highlightTone = const Value.absent(),
                Value<int> shadowTone = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<int> sharpness = const Value.absent(),
                Value<int> highIsoNr = const Value.absent(),
                Value<int?> clarity = const Value.absent(),
                Value<String?> portraitEnhancement = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => RecipesCompanion.insert(
                id: id,
                name: name,
                cameraModel: cameraModel,
                filmSimulation: filmSimulation,
                grainEffect: grainEffect,
                grainSize: grainSize,
                colorChromeEffect: colorChromeEffect,
                colorChromeFxBlue: colorChromeFxBlue,
                whiteBalance: whiteBalance,
                wbKelvin: wbKelvin,
                wbShiftR: wbShiftR,
                wbShiftB: wbShiftB,
                dynamicRange: dynamicRange,
                dRangePriority: dRangePriority,
                highlightTone: highlightTone,
                shadowTone: shadowTone,
                color: color,
                sharpness: sharpness,
                highIsoNr: highIsoNr,
                clarity: clarity,
                portraitEnhancement: portraitEnhancement,
                notes: notes,
                isFavorite: isFavorite,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecipesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeTagsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (recipeTagsRefs) db.recipeTags],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (recipeTagsRefs)
                    await $_getPrefetchedData<Recipe, $RecipesTable, RecipeTag>(
                      currentTable: table,
                      referencedTable: $$RecipesTableReferences
                          ._recipeTagsRefsTable(db),
                      managerFromTypedResult: (p0) => $$RecipesTableReferences(
                        db,
                        table,
                        p0,
                      ).recipeTagsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.recipeId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RecipesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipesTable,
      Recipe,
      $$RecipesTableFilterComposer,
      $$RecipesTableOrderingComposer,
      $$RecipesTableAnnotationComposer,
      $$RecipesTableCreateCompanionBuilder,
      $$RecipesTableUpdateCompanionBuilder,
      (Recipe, $$RecipesTableReferences),
      Recipe,
      PrefetchHooks Function({bool recipeTagsRefs})
    >;
typedef $$TagCategoriesTableCreateCompanionBuilder =
    TagCategoriesCompanion Function({
      Value<int> id,
      required String nameZh,
      required String nameEn,
      Value<int> sortOrder,
    });
typedef $$TagCategoriesTableUpdateCompanionBuilder =
    TagCategoriesCompanion Function({
      Value<int> id,
      Value<String> nameZh,
      Value<String> nameEn,
      Value<int> sortOrder,
    });

final class $$TagCategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $TagCategoriesTable, TagCategory> {
  $$TagCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$TagsTable, List<Tag>> _tagsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.tags,
    aliasName: $_aliasNameGenerator(db.tagCategories.id, db.tags.categoryId),
  );

  $$TagsTableProcessedTableManager get tagsRefs {
    final manager = $$TagsTableTableManager(
      $_db,
      $_db.tags,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TagCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $TagCategoriesTable> {
  $$TagCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameZh => $composableBuilder(
    column: $table.nameZh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> tagsRefs(
    Expression<bool> Function($$TagsTableFilterComposer f) f,
  ) {
    final $$TagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableFilterComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $TagCategoriesTable> {
  $$TagCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameZh => $composableBuilder(
    column: $table.nameZh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TagCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TagCategoriesTable> {
  $$TagCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameZh =>
      $composableBuilder(column: $table.nameZh, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> tagsRefs<T extends Object>(
    Expression<T> Function($$TagsTableAnnotationComposer a) f,
  ) {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableAnnotationComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TagCategoriesTable,
          TagCategory,
          $$TagCategoriesTableFilterComposer,
          $$TagCategoriesTableOrderingComposer,
          $$TagCategoriesTableAnnotationComposer,
          $$TagCategoriesTableCreateCompanionBuilder,
          $$TagCategoriesTableUpdateCompanionBuilder,
          (TagCategory, $$TagCategoriesTableReferences),
          TagCategory,
          PrefetchHooks Function({bool tagsRefs})
        > {
  $$TagCategoriesTableTableManager(_$AppDatabase db, $TagCategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nameZh = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => TagCategoriesCompanion(
                id: id,
                nameZh: nameZh,
                nameEn: nameEn,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nameZh,
                required String nameEn,
                Value<int> sortOrder = const Value.absent(),
              }) => TagCategoriesCompanion.insert(
                id: id,
                nameZh: nameZh,
                nameEn: nameEn,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TagCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tagsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (tagsRefs) db.tags],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (tagsRefs)
                    await $_getPrefetchedData<
                      TagCategory,
                      $TagCategoriesTable,
                      Tag
                    >(
                      currentTable: table,
                      referencedTable: $$TagCategoriesTableReferences
                          ._tagsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TagCategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).tagsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.categoryId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TagCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TagCategoriesTable,
      TagCategory,
      $$TagCategoriesTableFilterComposer,
      $$TagCategoriesTableOrderingComposer,
      $$TagCategoriesTableAnnotationComposer,
      $$TagCategoriesTableCreateCompanionBuilder,
      $$TagCategoriesTableUpdateCompanionBuilder,
      (TagCategory, $$TagCategoriesTableReferences),
      TagCategory,
      PrefetchHooks Function({bool tagsRefs})
    >;
typedef $$TagsTableCreateCompanionBuilder =
    TagsCompanion Function({
      Value<int> id,
      required int categoryId,
      required String nameZh,
      required String nameEn,
      Value<int> sortOrder,
    });
typedef $$TagsTableUpdateCompanionBuilder =
    TagsCompanion Function({
      Value<int> id,
      Value<int> categoryId,
      Value<String> nameZh,
      Value<String> nameEn,
      Value<int> sortOrder,
    });

final class $$TagsTableReferences
    extends BaseReferences<_$AppDatabase, $TagsTable, Tag> {
  $$TagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TagCategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.tagCategories.createAlias(
        $_aliasNameGenerator(db.tags.categoryId, db.tagCategories.id),
      );

  $$TagCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$TagCategoriesTableTableManager(
      $_db,
      $_db.tagCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RecipeTagsTable, List<RecipeTag>>
  _recipeTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recipeTags,
    aliasName: $_aliasNameGenerator(db.tags.id, db.recipeTags.tagId),
  );

  $$RecipeTagsTableProcessedTableManager get recipeTagsRefs {
    final manager = $$RecipeTagsTableTableManager(
      $_db,
      $_db.recipeTags,
    ).filter((f) => f.tagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recipeTagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TagsTableFilterComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameZh => $composableBuilder(
    column: $table.nameZh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$TagCategoriesTableFilterComposer get categoryId {
    final $$TagCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.tagCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.tagCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> recipeTagsRefs(
    Expression<bool> Function($$RecipeTagsTableFilterComposer f) f,
  ) {
    final $$RecipeTagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeTagsTableFilterComposer(
            $db: $db,
            $table: $db.recipeTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagsTableOrderingComposer extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameZh => $composableBuilder(
    column: $table.nameZh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$TagCategoriesTableOrderingComposer get categoryId {
    final $$TagCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.tagCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.tagCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TagsTable> {
  $$TagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameZh =>
      $composableBuilder(column: $table.nameZh, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$TagCategoriesTableAnnotationComposer get categoryId {
    final $$TagCategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.tagCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagCategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.tagCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> recipeTagsRefs<T extends Object>(
    Expression<T> Function($$RecipeTagsTableAnnotationComposer a) f,
  ) {
    final $$RecipeTagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeTags,
      getReferencedColumn: (t) => t.tagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeTagsTableAnnotationComposer(
            $db: $db,
            $table: $db.recipeTags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TagsTable,
          Tag,
          $$TagsTableFilterComposer,
          $$TagsTableOrderingComposer,
          $$TagsTableAnnotationComposer,
          $$TagsTableCreateCompanionBuilder,
          $$TagsTableUpdateCompanionBuilder,
          (Tag, $$TagsTableReferences),
          Tag,
          PrefetchHooks Function({bool categoryId, bool recipeTagsRefs})
        > {
  $$TagsTableTableManager(_$AppDatabase db, $TagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<String> nameZh = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => TagsCompanion(
                id: id,
                categoryId: categoryId,
                nameZh: nameZh,
                nameEn: nameEn,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoryId,
                required String nameZh,
                required String nameEn,
                Value<int> sortOrder = const Value.absent(),
              }) => TagsCompanion.insert(
                id: id,
                categoryId: categoryId,
                nameZh: nameZh,
                nameEn: nameEn,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$TagsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({categoryId = false, recipeTagsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (recipeTagsRefs) db.recipeTags],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (categoryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoryId,
                                    referencedTable: $$TagsTableReferences
                                        ._categoryIdTable(db),
                                    referencedColumn: $$TagsTableReferences
                                        ._categoryIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recipeTagsRefs)
                        await $_getPrefetchedData<Tag, $TagsTable, RecipeTag>(
                          currentTable: table,
                          referencedTable: $$TagsTableReferences
                              ._recipeTagsRefsTable(db),
                          managerFromTypedResult: (p0) => $$TagsTableReferences(
                            db,
                            table,
                            p0,
                          ).recipeTagsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.tagId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TagsTable,
      Tag,
      $$TagsTableFilterComposer,
      $$TagsTableOrderingComposer,
      $$TagsTableAnnotationComposer,
      $$TagsTableCreateCompanionBuilder,
      $$TagsTableUpdateCompanionBuilder,
      (Tag, $$TagsTableReferences),
      Tag,
      PrefetchHooks Function({bool categoryId, bool recipeTagsRefs})
    >;
typedef $$RecipeTagsTableCreateCompanionBuilder =
    RecipeTagsCompanion Function({
      required int recipeId,
      required int tagId,
      Value<int> rowid,
    });
typedef $$RecipeTagsTableUpdateCompanionBuilder =
    RecipeTagsCompanion Function({
      Value<int> recipeId,
      Value<int> tagId,
      Value<int> rowid,
    });

final class $$RecipeTagsTableReferences
    extends BaseReferences<_$AppDatabase, $RecipeTagsTable, RecipeTag> {
  $$RecipeTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RecipesTable _recipeIdTable(_$AppDatabase db) => db.recipes
      .createAlias($_aliasNameGenerator(db.recipeTags.recipeId, db.recipes.id));

  $$RecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<int>('recipe_id')!;

    final manager = $$RecipesTableTableManager(
      $_db,
      $_db.recipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TagsTable _tagIdTable(_$AppDatabase db) => db.tags.createAlias(
    $_aliasNameGenerator(db.recipeTags.tagId, db.tags.id),
  );

  $$TagsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<int>('tag_id')!;

    final manager = $$TagsTableTableManager(
      $_db,
      $_db.tags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecipeTagsTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeTagsTable> {
  $$RecipeTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableFilterComposer get tagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableFilterComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeTagsTable> {
  $$RecipeTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableOrderingComposer get tagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableOrderingComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeTagsTable> {
  $$RecipeTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TagsTableAnnotationComposer get tagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tagId,
      referencedTable: $db.tags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TagsTableAnnotationComposer(
            $db: $db,
            $table: $db.tags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeTagsTable,
          RecipeTag,
          $$RecipeTagsTableFilterComposer,
          $$RecipeTagsTableOrderingComposer,
          $$RecipeTagsTableAnnotationComposer,
          $$RecipeTagsTableCreateCompanionBuilder,
          $$RecipeTagsTableUpdateCompanionBuilder,
          (RecipeTag, $$RecipeTagsTableReferences),
          RecipeTag,
          PrefetchHooks Function({bool recipeId, bool tagId})
        > {
  $$RecipeTagsTableTableManager(_$AppDatabase db, $RecipeTagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> recipeId = const Value.absent(),
                Value<int> tagId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipeTagsCompanion(
                recipeId: recipeId,
                tagId: tagId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int recipeId,
                required int tagId,
                Value<int> rowid = const Value.absent(),
              }) => RecipeTagsCompanion.insert(
                recipeId: recipeId,
                tagId: tagId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecipeTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false, tagId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.recipeId,
                                referencedTable: $$RecipeTagsTableReferences
                                    ._recipeIdTable(db),
                                referencedColumn: $$RecipeTagsTableReferences
                                    ._recipeIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (tagId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tagId,
                                referencedTable: $$RecipeTagsTableReferences
                                    ._tagIdTable(db),
                                referencedColumn: $$RecipeTagsTableReferences
                                    ._tagIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecipeTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeTagsTable,
      RecipeTag,
      $$RecipeTagsTableFilterComposer,
      $$RecipeTagsTableOrderingComposer,
      $$RecipeTagsTableAnnotationComposer,
      $$RecipeTagsTableCreateCompanionBuilder,
      $$RecipeTagsTableUpdateCompanionBuilder,
      (RecipeTag, $$RecipeTagsTableReferences),
      RecipeTag,
      PrefetchHooks Function({bool recipeId, bool tagId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RecipesTableTableManager get recipes =>
      $$RecipesTableTableManager(_db, _db.recipes);
  $$TagCategoriesTableTableManager get tagCategories =>
      $$TagCategoriesTableTableManager(_db, _db.tagCategories);
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$RecipeTagsTableTableManager get recipeTags =>
      $$RecipeTagsTableTableManager(_db, _db.recipeTags);
}
