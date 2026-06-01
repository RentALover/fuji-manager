import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/database/database.dart';
import '../../../data/repositories/recipe_repository.dart';
import '../../../data/repositories/tag_repository.dart';
import '../../../main.dart';
import 'filter_provider.dart';

part 'recipe_list_provider.g.dart';

@riverpod
RecipeRepository recipeRepository(RecipeRepositoryRef ref) {
  final db = ref.watch(databaseProvider);
  return RecipeRepository(db);
}

@riverpod
TagRepository tagRepository(TagRepositoryRef ref) {
  final db = ref.watch(databaseProvider);
  return TagRepository(db);
}

@riverpod
Stream<List<Recipe>> recipeList(RecipeListRef ref) {
  final repo = ref.watch(recipeRepositoryProvider);
  final filter = ref.watch(filterProvider);
  final query = ref.watch(searchQueryProvider);

  // Base stream: search > favorites > all
  final Stream<List<Recipe>> source;
  if (query.isNotEmpty) {
    source = repo.search(query);
  } else if (filter.onlyFavorites) {
    source = repo.watchFavorites();
  } else {
    source = repo.watchAll();
  }

  // Build a controller to allow async filtering while keeping reactivity
  final controller = StreamController<List<Recipe>>();

  source.listen((recipes) async {
    var filtered = recipes;

    // Apply film simulation filter (exact match on enum name)
    if (filter.filmSimulation != null) {
      filtered = filtered
          .where((r) => r.filmSimulation == filter.filmSimulation)
          .toList();
    }

    // Apply camera model filter (exact match)
    if (filter.cameraModel != null) {
      filtered = filtered
          .where((r) => r.cameraModel == filter.cameraModel)
          .toList();
    }

    // Apply tag-based filters (async DB query)
    if (filter.subjectTag != null || filter.weatherTag != null) {
      var tagFilteredIds = <int>{};
      if (filter.subjectTag != null) {
        final ids = await repo.getRecipeIdsByTagName(filter.subjectTag!);
        tagFilteredIds.addAll(ids);
      }
      if (filter.weatherTag != null) {
        final ids = await repo.getRecipeIdsByTagName(filter.weatherTag!);
        if (tagFilteredIds.isEmpty) {
          tagFilteredIds.addAll(ids);
        } else {
          tagFilteredIds = tagFilteredIds.intersection(ids.toSet());
        }
      }
      if (tagFilteredIds.isNotEmpty) {
        filtered =
            filtered.where((r) => tagFilteredIds.contains(r.id)).toList();
      } else {
        filtered = [];
      }
    }

    controller.add(filtered);
  }, onError: controller.addError);

  ref.onDispose(() => controller.close());
  return controller.stream;
}

@riverpod
Stream<List<Tag>> allTags(AllTagsRef ref) {
  final repo = ref.watch(tagRepositoryProvider);
  return repo.watchAllTags();
}

@riverpod
Stream<List<TagCategory>> allCategories(AllCategoriesRef ref) {
  final repo = ref.watch(tagRepositoryProvider);
  return repo.watchCategories();
}

@riverpod
Future<List<TagWithCategory>> recipeTagsForCard(RecipeTagsForCardRef ref, int recipeId) async {
  final repo = ref.watch(tagRepositoryProvider);
  return repo.getTagsForRecipe(recipeId);
}

@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';
}
