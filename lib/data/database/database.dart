import 'package:drift/drift.dart';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'database.g.dart';

class Recipes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1)();
  TextColumn get cameraModel => text().withDefault(const Constant(''))();

  TextColumn get filmSimulation => text().withDefault(const Constant('PROVIA'))();
  TextColumn get grainEffect => text().withDefault(const Constant('OFF'))();
  TextColumn get grainSize => text().withDefault(const Constant('SMALL'))();
  TextColumn get colorChromeEffect => text().withDefault(const Constant('OFF'))();
  TextColumn get colorChromeFxBlue => text().withDefault(const Constant('OFF'))();
  TextColumn get whiteBalance => text().withDefault(const Constant('AUTO'))();
  IntColumn get wbKelvin => integer().nullable()();
  IntColumn get wbShiftR => integer().withDefault(const Constant(0))();
  IntColumn get wbShiftB => integer().withDefault(const Constant(0))();
  TextColumn get dynamicRange => text().withDefault(const Constant('AUTO'))();
  TextColumn get dRangePriority => text().withDefault(const Constant('OFF'))();
  IntColumn get highlightTone => integer().withDefault(const Constant(0))();
  IntColumn get shadowTone => integer().withDefault(const Constant(0))();
  IntColumn get color => integer().withDefault(const Constant(0))();
  IntColumn get sharpness => integer().withDefault(const Constant(0))();
  IntColumn get highIsoNr => integer().withDefault(const Constant(0))();
  IntColumn get clarity => integer().nullable()();
  TextColumn get portraitEnhancement => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

class TagCategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameZh => text()();
  TextColumn get nameEn => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

class Tags extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoryId => integer().references(TagCategories, #id, onDelete: KeyAction.cascade)();
  TextColumn get nameZh => text()();
  TextColumn get nameEn => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

class RecipeTags extends Table {
  IntColumn get recipeId => integer().references(Recipes, #id, onDelete: KeyAction.cascade)();
  IntColumn get tagId => integer().references(Tags, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column> get primaryKey => {recipeId, tagId};
}

@DriftDatabase(tables: [Recipes, TagCategories, Tags, RecipeTags])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
        await _seedTags(m);
      },
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          // Update grainSize: set NULL values to 'SMALL'
          await customStatement(
            "UPDATE recipes SET grain_size = 'SMALL' WHERE grain_size IS NULL",
          );
          // Update dynamicRange: change 'DR100' to 'AUTO' for existing recipes
          await customStatement(
            "UPDATE recipes SET dynamic_range = 'AUTO' WHERE dynamic_range = 'DR100'",
          );
          // Remove deprecated tags
          await customStatement(
            "DELETE FROM recipe_tags WHERE tag_id IN (SELECT id FROM tags WHERE name_zh IN ('胶片感', '复古'))",
          );
          await customStatement(
            "DELETE FROM tags WHERE name_zh IN ('胶片感', '复古')",
          );
        }
      },
    );
  }

  Future<void> _seedTags(Migrator m) async {
    await customStatement('DELETE FROM recipe_tags');
    await customStatement('DELETE FROM tags');
    await customStatement('DELETE FROM tag_categories');

    final List<_TagSeed> seeds = [
      _TagSeed('拍摄主题', 'Subject', [
        ('风光', 'Landscape'),
        ('人像', 'Portrait'),
        ('街头', 'Street'),
        ('静物', 'Still Life'),
        ('通用', 'General'),
        ('黑白', 'Black & White'),
        ('建筑', 'Architecture'),
        ('美食', 'Food'),
        ('旅行', 'Travel'),
        ('夜景', 'Night Scene'),
        ('微距', 'Macro'),
      ]),
      _TagSeed('天气/光线', 'Weather & Light', [
        ('晴天', 'Sunny'),
        ('阴天', 'Cloudy'),
        ('雨天', 'Rainy'),
        ('室内', 'Indoor'),
        ('黄昏', 'Golden Hour'),
        ('雪天', 'Snow'),
        ('强光', 'Harsh Light'),
        ('柔和光', 'Soft Light'),
        ('清晨', 'Morning'),
        ('夜晚', 'Night'),
      ]),
      _TagSeed('季节', 'Season', [
        ('春', 'Spring'),
        ('夏', 'Summer'),
        ('秋', 'Autumn'),
        ('冬', 'Winter'),
      ]),
    ];

    for (var i = 0; i < seeds.length; i++) {
      final catId = await into(tagCategories).insert(
        TagCategoriesCompanion(
          nameZh: Value(seeds[i].catZh),
          nameEn: Value(seeds[i].catEn),
          sortOrder: Value(i),
        ),
      );
      for (var j = 0; j < seeds[i].tagNames.length; j++) {
        await into(tags).insert(
          TagsCompanion(
            categoryId: Value(catId),
            nameZh: Value(seeds[i].tagNames[j].$1),
            nameEn: Value(seeds[i].tagNames[j].$2),
            sortOrder: Value(j),
          ),
        );
      }
    }
  }

  // Recipe CRUD
  Future<List<Recipe>> get allRecipes =>
      (select(recipes)..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).get();

  Stream<List<Recipe>> watchAllRecipes() =>
      (select(recipes)..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).watch();

  Stream<List<Recipe>> watchFavorites() =>
      (select(recipes)
            ..where((t) => t.isFavorite.equals(true))
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
          .watch();

  Future<List<int>> getRecipeIdsByTagName(String tagName) async {
    final result = await customSelect(
      'SELECT DISTINCT recipe_tags.recipe_id FROM recipe_tags '
      'JOIN tags ON tags.id = recipe_tags.tag_id '
      'WHERE tags.name_zh = ?',
      variables: [Variable.withString(tagName)],
      readsFrom: {recipeTags, tags},
    ).get();
    return result.map((r) => r.readInt('recipe_id')!).toList();
  }

  Stream<List<Recipe>> searchRecipes(String query) {
    final q = '%$query%';
    // Build recipe field filter
    final baseFilter = (Recipes t) =>
        t.name.like(q) |
        t.cameraModel.like(q) |
        t.notes.like(q) |
        t.filmSimulation.like(q);

    return (select(recipes)
          ..where(baseFilter)
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();
  }


  Future<Recipe?> getRecipe(int id) =>
      (select(recipes)..where((t) => t.id.equals(id))).getSingleOrNull();

  Stream<Recipe?> watchRecipe(int id) =>
      (select(recipes)..where((t) => t.id.equals(id))).watchSingleOrNull();

  Future<int> insertRecipe(Insertable<Recipe> recipe) => into(recipes).insert(recipe);

  Future<int> updateRecipe(Insertable<Recipe> recipe) {
    // Extract companion to build partial update
    final companion = recipe as RecipesCompanion;
    return (update(recipes)..where((t) => t.id.equals(companion.id.value)))
        .write(companion);
  }

  Future<int> deleteRecipe(int id) =>
      (delete(recipes)..where((t) => t.id.equals(id))).go();

  Future<int> toggleFavorite(int id, bool value) =>
      (update(recipes)..where((t) => t.id.equals(id)))
          .write(RecipesCompanion(isFavorite: Value(value)));

  // Tags
  Future<List<TagCategory>> get allCategories =>
      (select(tagCategories)..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).get();

  Stream<List<TagCategory>> watchAllCategories() =>
      (select(tagCategories)..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).watch();

  Stream<List<Tag>> watchAllTags() =>
      (select(tags)..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])).watch();

  Future<Tag?> getTagByName(String nameZh) =>
      (select(tags)..where((t) => t.nameZh.equals(nameZh))).getSingleOrNull();

  // Recipe-Tag junction
  Future<void> setRecipeTags(int recipeId, List<int> tagIds) async {
    await (delete(recipeTags)..where((t) => t.recipeId.equals(recipeId))).go();
    if (tagIds.isEmpty) return;
    for (final tagId in tagIds) {
      await into(recipeTags).insert(
        RecipeTagsCompanion.insert(recipeId: recipeId, tagId: tagId),
      );
    }
  }

  Stream<List<int>> watchRecipeTagIds(int recipeId) =>
      (select(recipeTags)..where((t) => t.recipeId.equals(recipeId)))
          .map((r) => r.tagId)
          .watch();

  Future<List<TagWithCategory>> getTagsForRecipe(int recipeId) {
    final query = select(tags).join([
      innerJoin(recipeTags, recipeTags.tagId.equalsExp(tags.id)),
      innerJoin(tagCategories, tagCategories.id.equalsExp(tags.categoryId)),
    ])
      ..where(recipeTags.recipeId.equals(recipeId))
      ..orderBy([
        OrderingTerm(expression: tagCategories.sortOrder),
        OrderingTerm(expression: tags.sortOrder),
      ]);
    return query.map((row) => TagWithCategory(
          tag: row.readTable(tags),
          categoryName: row.readTable(tagCategories).nameZh,
        )).get();
  }
}

class TagWithCategory {
  final Tag tag;
  final String categoryName;

  TagWithCategory({required this.tag, required this.categoryName});
}

class _TagSeed {
  final String catZh;
  final String catEn;
  final List<(String, String)> tagNames;

  _TagSeed(this.catZh, this.catEn, this.tagNames);
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = p.join(dbFolder.path, 'fuji_darkroom.sqlite');
    return NativeDatabase.createInBackground(File(file));
  });
}
