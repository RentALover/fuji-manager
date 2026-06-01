import '../database/database.dart';

class TagRepository {
  final AppDatabase _db;

  TagRepository(this._db);

  Stream<List<TagCategory>> watchCategories() => _db.watchAllCategories();
  Stream<List<Tag>> watchAllTags() => _db.watchAllTags();
  Future<List<TagWithCategory>> getTagsForRecipe(int recipeId) =>
      _db.getTagsForRecipe(recipeId);
  Future<Tag?> getTagByName(String name) => _db.getTagByName(name);
}
