import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filter_provider.g.dart';

class RecipeFilter {
  final bool onlyFavorites;
  final String? filmSimulation;
  final String? cameraModel;
  final String? subjectTag;
  final String? weatherTag;

  const RecipeFilter({
    this.onlyFavorites = false,
    this.filmSimulation,
    this.cameraModel,
    this.subjectTag,
    this.weatherTag,
  });

  RecipeFilter copyWith({
    bool? onlyFavorites,
    String? Function()? filmSimulation,
    String? Function()? cameraModel,
    String? Function()? subjectTag,
    String? Function()? weatherTag,
  }) {
    return RecipeFilter(
      onlyFavorites: onlyFavorites ?? this.onlyFavorites,
      filmSimulation: filmSimulation != null ? filmSimulation() : this.filmSimulation,
      cameraModel: cameraModel != null ? cameraModel() : this.cameraModel,
      subjectTag: subjectTag != null ? subjectTag() : this.subjectTag,
      weatherTag: weatherTag != null ? weatherTag() : this.weatherTag,
    );
  }

  bool get hasActiveFilters =>
      onlyFavorites ||
      filmSimulation != null ||
      cameraModel != null ||
      subjectTag != null ||
      weatherTag != null;
}

@riverpod
class Filter extends _$Filter {
  @override
  RecipeFilter build() => const RecipeFilter();

  void toggleFavorites() {
    state = state.copyWith(onlyFavorites: !state.onlyFavorites);
  }

  void setFilmSimulation(String? v) {
    state = state.copyWith(filmSimulation: () => v);
  }

  void setCameraModel(String? v) {
    state = state.copyWith(cameraModel: () => v);
  }

  void setSubjectTag(String? v) {
    state = state.copyWith(subjectTag: () => v);
  }

  void setWeatherTag(String? v) {
    state = state.copyWith(weatherTag: () => v);
  }

  void clearAll() {
    state = const RecipeFilter();
  }
}
