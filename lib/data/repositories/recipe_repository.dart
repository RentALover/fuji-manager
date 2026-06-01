import 'dart:async';

import '../database/database.dart';

class RecipeRepository {
  final AppDatabase _db;

  RecipeRepository(this._db);

  Stream<List<Recipe>> watchAll() => _db.watchAllRecipes();
  Stream<List<Recipe>> watchFavorites() => _db.watchFavorites();
  Stream<List<Recipe>> search(String query) => _db.searchRecipes(query);
  Future<List<int>> getRecipeIdsByTagName(String tagName) =>
      _db.getRecipeIdsByTagName(tagName);
  Stream<Recipe?> watchById(int id) => _db.watchRecipe(id);
  Future<Recipe?> getById(int id) => _db.getRecipe(id);

  Future<Recipe> create(RecipesCompanion recipe, List<int> tagIds) async {
    final id = await _db.insertRecipe(recipe);
    await _db.setRecipeTags(id, tagIds);
    return (await _db.getRecipe(id))!;
  }

  Future<void> update(int id, RecipesCompanion recipe, List<int> tagIds) async {
    await _db.updateRecipe(recipe);
    await _db.setRecipeTags(id, tagIds);
  }

  Future<void> delete(int id) => _db.deleteRecipe(id);
  Future<void> toggleFavorite(int id, bool value) => _db.toggleFavorite(id, value);

  Stream<List<int>> watchTagIds(int recipeId) => _db.watchRecipeTagIds(recipeId);
  Future<List<TagWithCategory>> getTagsForRecipe(int recipeId) =>
      _db.getTagsForRecipe(recipeId);
}
