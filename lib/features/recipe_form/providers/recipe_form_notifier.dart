import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/database/database.dart';
import '../../../core/constants/recipe_enums.dart';
import '../../../core/constants/app_constants.dart';

part 'recipe_form_notifier.g.dart';

class RecipeFormState {
  final int? editingId;
  final String name;
  final String cameraModel;
  final FilmSimulation filmSimulation;
  final GrainEffect grainEffect;
  final GrainSize grainSize;
  final ColorChromeEffect colorChromeEffect;
  final ColorChromeEffect colorChromeFxBlue;
  final WhiteBalance whiteBalance;
  final int wbKelvin;
  final bool wbShiftEnabled;
  final int wbShiftR;
  final int wbShiftB;
  final DynamicRange dynamicRange;
  final DRangePriority dRangePriority;
  final int highlightTone;
  final int shadowTone;
  final int color;
  final int sharpness;
  final int highIsoNr;
  final int? clarity;
  final PortraitEnhancement? portraitEnhancement;
  final String notes;
  final List<int> selectedTagIds;
  final bool showAdvanced;

  const RecipeFormState({
    this.editingId,
    this.name = '',
    this.cameraModel = AppConstants.defaultCameraModel,
    this.filmSimulation = FilmSimulation.provia,
    this.grainEffect = GrainEffect.off,
    this.grainSize = GrainSize.small,
    this.colorChromeEffect = ColorChromeEffect.off,
    this.colorChromeFxBlue = ColorChromeEffect.off,
    this.whiteBalance = WhiteBalance.auto,
    this.wbKelvin = AppConstants.kelvinDefault,
    this.wbShiftEnabled = false,
    this.wbShiftR = 0,
    this.wbShiftB = 0,
    this.dynamicRange = DynamicRange.auto,
    this.dRangePriority = DRangePriority.off,
    this.highlightTone = 0,
    this.shadowTone = 0,
    this.color = 0,
    this.sharpness = 0,
    this.highIsoNr = 0,
    this.clarity,
    this.portraitEnhancement,
    this.notes = '',
    this.selectedTagIds = const [],
    this.showAdvanced = false,
  });

  RecipeFormState copyWith({
    int? editingId,
    String? name,
    String? cameraModel,
    FilmSimulation? filmSimulation,
    GrainEffect? grainEffect,
    GrainSize? grainSize,
    ColorChromeEffect? colorChromeEffect,
    ColorChromeEffect? colorChromeFxBlue,
    WhiteBalance? whiteBalance,
    int? wbKelvin,
    bool? wbShiftEnabled,
    int? wbShiftR,
    int? wbShiftB,
    DynamicRange? dynamicRange,
    DRangePriority? dRangePriority,
    int? highlightTone,
    int? shadowTone,
    int? color,
    int? sharpness,
    int? highIsoNr,
    Object? clarity = _sentinel,
    Object? portraitEnhancement = _sentinel,
    String? notes,
    List<int>? selectedTagIds,
    bool? showAdvanced,
  }) {
    return RecipeFormState(
      editingId: editingId ?? this.editingId,
      name: name ?? this.name,
      cameraModel: cameraModel ?? this.cameraModel,
      filmSimulation: filmSimulation ?? this.filmSimulation,
      grainEffect: grainEffect ?? this.grainEffect,
      grainSize: grainSize ?? this.grainSize,
      colorChromeEffect: colorChromeEffect ?? this.colorChromeEffect,
      colorChromeFxBlue: colorChromeFxBlue ?? this.colorChromeFxBlue,
      whiteBalance: whiteBalance ?? this.whiteBalance,
      wbKelvin: wbKelvin ?? this.wbKelvin,
      wbShiftEnabled: wbShiftEnabled ?? this.wbShiftEnabled,
      wbShiftR: wbShiftR ?? this.wbShiftR,
      wbShiftB: wbShiftB ?? this.wbShiftB,
      dynamicRange: dynamicRange ?? this.dynamicRange,
      dRangePriority: dRangePriority ?? this.dRangePriority,
      highlightTone: highlightTone ?? this.highlightTone,
      shadowTone: shadowTone ?? this.shadowTone,
      color: color ?? this.color,
      sharpness: sharpness ?? this.sharpness,
      highIsoNr: highIsoNr ?? this.highIsoNr,
      clarity: clarity == _sentinel ? this.clarity : clarity as int?,
      portraitEnhancement: portraitEnhancement == _sentinel
          ? this.portraitEnhancement
          : portraitEnhancement as PortraitEnhancement?,
      notes: notes ?? this.notes,
      selectedTagIds: selectedTagIds ?? this.selectedTagIds,
      showAdvanced: showAdvanced ?? this.showAdvanced,
    );
  }

  static const _sentinel = Object();

  bool get isKelvin => whiteBalance == WhiteBalance.kelvin;

  RecipesCompanion toCompanion() {
    final now = DateTime.now();
    return RecipesCompanion(
      name: Value(name),
      cameraModel: Value(cameraModel),
      filmSimulation: Value(filmSimulation.name),
      grainEffect: Value(grainEffect.name),
      grainSize: Value(grainSize.name),
      colorChromeEffect: Value(colorChromeEffect.name),
      colorChromeFxBlue: Value(colorChromeFxBlue.name),
      whiteBalance: Value(whiteBalance.name),
      wbKelvin: Value(isKelvin ? wbKelvin : null),
      wbShiftR: Value(wbShiftEnabled ? wbShiftR : 0),
      wbShiftB: Value(wbShiftEnabled ? wbShiftB : 0),
      dynamicRange: Value(dynamicRange.name),
      dRangePriority: Value(dRangePriority.name),
      highlightTone: Value(highlightTone),
      shadowTone: Value(shadowTone),
      color: Value(color),
      sharpness: Value(sharpness),
      highIsoNr: Value(highIsoNr),
      clarity: Value(clarity),
      portraitEnhancement: Value(portraitEnhancement?.name),
      notes: Value(notes),
      isFavorite: const Value(false),
      createdAt: Value(now),
      updatedAt: Value(now),
    );
  }

  RecipesCompanion toUpdateCompanion() {
    final now = DateTime.now();
    return RecipesCompanion(
      id: Value(editingId!),
      name: Value(name),
      cameraModel: Value(cameraModel),
      filmSimulation: Value(filmSimulation.name),
      grainEffect: Value(grainEffect.name),
      grainSize: Value(grainSize.name),
      colorChromeEffect: Value(colorChromeEffect.name),
      colorChromeFxBlue: Value(colorChromeFxBlue.name),
      whiteBalance: Value(whiteBalance.name),
      wbKelvin: Value(isKelvin ? wbKelvin : null),
      wbShiftR: Value(wbShiftEnabled ? wbShiftR : 0),
      wbShiftB: Value(wbShiftEnabled ? wbShiftB : 0),
      dynamicRange: Value(dynamicRange.name),
      dRangePriority: Value(dRangePriority.name),
      highlightTone: Value(highlightTone),
      shadowTone: Value(shadowTone),
      color: Value(color),
      sharpness: Value(sharpness),
      highIsoNr: Value(highIsoNr),
      clarity: Value(clarity),
      portraitEnhancement: Value(portraitEnhancement?.name),
      notes: Value(notes),
      updatedAt: Value(now),
    );
  }
}

@riverpod
class RecipeFormNotifier extends _$RecipeFormNotifier {
  @override
  RecipeFormState build() => const RecipeFormState();

  void initForEdit(Recipe recipe, List<int> tagIds) {
    state = RecipeFormState(
      editingId: recipe.id,
      name: recipe.name,
      cameraModel: recipe.cameraModel.isNotEmpty
          ? recipe.cameraModel
          : AppConstants.defaultCameraModel,
      filmSimulation: _parseEnum(FilmSimulation.values, recipe.filmSimulation),
      grainEffect: _parseEnum(GrainEffect.values, recipe.grainEffect),
      grainSize: recipe.grainSize != null
          ? _parseEnum(GrainSize.values, recipe.grainSize!)
          : GrainSize.small,
      colorChromeEffect:
          _parseEnum(ColorChromeEffect.values, recipe.colorChromeEffect),
      colorChromeFxBlue:
          _parseEnum(ColorChromeEffect.values, recipe.colorChromeFxBlue),
      whiteBalance: _parseEnum(WhiteBalance.values, recipe.whiteBalance),
      wbKelvin: recipe.wbKelvin ?? AppConstants.kelvinDefault,
      wbShiftEnabled: recipe.wbShiftR != 0 || recipe.wbShiftB != 0,
      wbShiftR: recipe.wbShiftR,
      wbShiftB: recipe.wbShiftB,
      dynamicRange: _parseEnum(DynamicRange.values, recipe.dynamicRange),
      dRangePriority:
          _parseEnum(DRangePriority.values, recipe.dRangePriority),
      highlightTone: recipe.highlightTone,
      shadowTone: recipe.shadowTone,
      color: recipe.color,
      sharpness: recipe.sharpness,
      highIsoNr: recipe.highIsoNr,
      clarity: recipe.clarity,
      portraitEnhancement: recipe.portraitEnhancement != null
          ? _parseEnum(PortraitEnhancement.values,
              recipe.portraitEnhancement!)
          : null,
      notes: recipe.notes,
      selectedTagIds: tagIds,
    );
  }

  void setName(String v) => state = state.copyWith(name: v);
  void setCameraModel(String v) => state = state.copyWith(cameraModel: v);
  void setFilmSimulation(FilmSimulation v) =>
      state = state.copyWith(filmSimulation: v);
  void setGrainEffect(GrainEffect v) => state = state.copyWith(grainEffect: v);
  void setGrainSize(GrainSize v) => state = state.copyWith(grainSize: v);
  void setColorChromeEffect(ColorChromeEffect v) =>
      state = state.copyWith(colorChromeEffect: v);
  void setColorChromeFxBlue(ColorChromeEffect v) =>
      state = state.copyWith(colorChromeFxBlue: v);
  void setWhiteBalance(WhiteBalance v) =>
      state = state.copyWith(whiteBalance: v);
  void setWbKelvin(int v) => state = state.copyWith(wbKelvin: v);
  void toggleWbShift() =>
      state = state.copyWith(wbShiftEnabled: !state.wbShiftEnabled);
  void setWbShiftR(int v) => state = state.copyWith(wbShiftR: v);
  void setWbShift(int r, int b) =>
      state = state.copyWith(wbShiftR: r, wbShiftB: b);
  void setDynamicRange(DynamicRange v) =>
      state = state.copyWith(dynamicRange: v);
  void setDRangePriority(DRangePriority v) =>
      state = state.copyWith(dRangePriority: v);
  void setHighlightTone(int v) => state = state.copyWith(highlightTone: v);
  void setShadowTone(int v) => state = state.copyWith(shadowTone: v);
  void setColor(int v) => state = state.copyWith(color: v);
  void setSharpness(int v) => state = state.copyWith(sharpness: v);
  void setHighIsoNr(int v) => state = state.copyWith(highIsoNr: v);
  void setClarity(int? v) => state = state.copyWith(clarity: v);
  void setPortraitEnhancement(PortraitEnhancement? v) =>
      state = state.copyWith(portraitEnhancement: v);
  void setNotes(String v) => state = state.copyWith(notes: v);
  void toggleTag(int tagId) {
    final ids = List<int>.from(state.selectedTagIds);
    if (ids.contains(tagId)) {
      ids.remove(tagId);
    } else {
      ids.add(tagId);
    }
    state = state.copyWith(selectedTagIds: ids);
  }

  void toggleAdvanced() =>
      state = state.copyWith(showAdvanced: !state.showAdvanced);

  String? validate() {
    if (state.name.trim().isEmpty) return '配方名称不能为空';
    return null;
  }

  T _parseEnum<T extends Enum>(List<T> values, String name) {
    return values.firstWhere((e) => e.name == name,
        orElse: () => values.first);
  }
}
