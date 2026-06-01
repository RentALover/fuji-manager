import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/database/database.dart';
import '../../recipe_list/providers/recipe_list_provider.dart';

part 'recipe_detail_provider.g.dart';

@riverpod
Stream<Recipe?> recipeById(RecipeByIdRef ref, int id) {
  final repo = ref.watch(recipeRepositoryProvider);
  return repo.watchById(id);
}

@riverpod
Stream<List<TagWithCategory>> recipeTags(RecipeTagsRef ref, int recipeId) {
  final repo = ref.watch(tagRepositoryProvider);
  Stream<List<TagWithCategory>>? stream;
  // Use an async generator to create the stream
  return Stream.fromFuture(repo.getTagsForRecipe(recipeId)).asBroadcastStream();
}
