import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/database/database.dart';
import 'recipe_list_provider.dart';

part 'favorite_recipes_provider.g.dart';

@riverpod
Stream<List<Recipe>> favoriteRecipes(FavoriteRecipesRef ref) {
  final repo = ref.watch(recipeRepositoryProvider);
  return repo.watchFavorites();
}
