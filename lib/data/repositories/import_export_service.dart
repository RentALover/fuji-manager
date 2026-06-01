import 'dart:convert';

import 'package:drift/drift.dart';

import '../database/database.dart';
import 'tag_repository.dart';

class RecipeExportData {
  final String name;
  final String cameraModel;
  final String filmSimulation;
  final String grainEffect;
  final String? grainSize;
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
  final List<String> tags;
  final String exportedAt;

  RecipeExportData({
    required this.name,
    required this.cameraModel,
    required this.filmSimulation,
    required this.grainEffect,
    this.grainSize,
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
    required this.tags,
    required this.exportedAt,
  });

  factory RecipeExportData.fromRecipe(Recipe recipe, List<String> tags) {
    return RecipeExportData(
      name: recipe.name,
      cameraModel: recipe.cameraModel,
      filmSimulation: recipe.filmSimulation,
      grainEffect: recipe.grainEffect,
      grainSize: recipe.grainSize,
      colorChromeEffect: recipe.colorChromeEffect,
      colorChromeFxBlue: recipe.colorChromeFxBlue,
      whiteBalance: recipe.whiteBalance,
      wbKelvin: recipe.wbKelvin,
      wbShiftR: recipe.wbShiftR,
      wbShiftB: recipe.wbShiftB,
      dynamicRange: recipe.dynamicRange,
      dRangePriority: recipe.dRangePriority,
      highlightTone: recipe.highlightTone,
      shadowTone: recipe.shadowTone,
      color: recipe.color,
      sharpness: recipe.sharpness,
      highIsoNr: recipe.highIsoNr,
      clarity: recipe.clarity,
      portraitEnhancement: recipe.portraitEnhancement,
      notes: recipe.notes,
      tags: tags,
      exportedAt: DateTime.now().toIso8601String(),
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'cameraModel': cameraModel,
        'filmSimulation': filmSimulation,
        'grainEffect': grainEffect,
        if (grainSize != null) 'grainSize': grainSize,
        'colorChromeEffect': colorChromeEffect,
        'colorChromeFxBlue': colorChromeFxBlue,
        'whiteBalance': whiteBalance,
        if (wbKelvin != null) 'wbKelvin': wbKelvin,
        'wbShiftR': wbShiftR,
        'wbShiftB': wbShiftB,
        'dynamicRange': dynamicRange,
        'dRangePriority': dRangePriority,
        'highlightTone': highlightTone,
        'shadowTone': shadowTone,
        'color': color,
        'sharpness': sharpness,
        'highIsoNr': highIsoNr,
        if (clarity != null) 'clarity': clarity,
        if (portraitEnhancement != null) 'portraitEnhancement': portraitEnhancement,
        'notes': notes,
        'tags': tags,
        'exportedAt': exportedAt,
      };

  factory RecipeExportData.fromJson(Map<String, dynamic> json) {
    return RecipeExportData(
      name: json['name'] as String,
      cameraModel: (json['cameraModel'] as String?) ?? '',
      filmSimulation: (json['filmSimulation'] as String?) ?? 'PROVIA',
      grainEffect: (json['grainEffect'] as String?) ?? 'OFF',
      grainSize: json['grainSize'] as String?,
      colorChromeEffect: (json['colorChromeEffect'] as String?) ?? 'OFF',
      colorChromeFxBlue: (json['colorChromeFxBlue'] as String?) ?? 'OFF',
      whiteBalance: (json['whiteBalance'] as String?) ?? 'AUTO',
      wbKelvin: json['wbKelvin'] as int?,
      wbShiftR: (json['wbShiftR'] as int?) ?? 0,
      wbShiftB: (json['wbShiftB'] as int?) ?? 0,
      dynamicRange: (json['dynamicRange'] as String?) ?? 'DR100',
      dRangePriority: (json['dRangePriority'] as String?) ?? 'OFF',
      highlightTone: (json['highlightTone'] as int?) ?? 0,
      shadowTone: (json['shadowTone'] as int?) ?? 0,
      color: (json['color'] as int?) ?? 0,
      sharpness: (json['sharpness'] as int?) ?? 0,
      highIsoNr: (json['highIsoNr'] as int?) ?? 0,
      clarity: json['clarity'] as int?,
      portraitEnhancement: json['portraitEnhancement'] as String?,
      notes: (json['notes'] as String?) ?? '',
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      exportedAt: (json['exportedAt'] as String?) ?? DateTime.now().toIso8601String(),
    );
  }

  String toJsonString() => const JsonEncoder.withIndent('  ').convert(toJson());
}

class ImportExportService {
  final TagRepository _tagRepository;

  ImportExportService(this._tagRepository);

  String exportToJsonString(Recipe recipe, List<String> tags) {
    return RecipeExportData.fromRecipe(recipe, tags).toJsonString();
  }

  RecipeExportData parseImport(String jsonString) {
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    return RecipeExportData.fromJson(json);
  }

  RecipesCompanion toRecipeCompanion(RecipeExportData data) {
    final now = DateTime.now();
    return RecipesCompanion(
      name: Value(data.name),
      cameraModel: Value(data.cameraModel),
      filmSimulation: Value(data.filmSimulation),
      grainEffect: Value(data.grainEffect),
      grainSize: Value(data.grainSize ?? 'SMALL'),
      colorChromeEffect: Value(data.colorChromeEffect),
      colorChromeFxBlue: Value(data.colorChromeFxBlue),
      whiteBalance: Value(data.whiteBalance),
      wbKelvin: Value(data.wbKelvin),
      wbShiftR: Value(data.wbShiftR),
      wbShiftB: Value(data.wbShiftB),
      dynamicRange: Value(data.dynamicRange),
      dRangePriority: Value(data.dRangePriority),
      highlightTone: Value(data.highlightTone),
      shadowTone: Value(data.shadowTone),
      color: Value(data.color),
      sharpness: Value(data.sharpness),
      highIsoNr: Value(data.highIsoNr),
      clarity: Value(data.clarity),
      portraitEnhancement: Value(data.portraitEnhancement),
      notes: Value(data.notes),
      isFavorite: const Value(false),
      createdAt: Value(now),
      updatedAt: Value(now),
    );
  }

  Future<List<int>> resolveTagIds(List<String> tagNames) async {
    final ids = <int>[];
    for (final name in tagNames) {
      final tag = await _tagRepository.getTagByName(name);
      if (tag != null) {
        ids.add(tag.id);
      }
    }
    return ids;
  }
}
