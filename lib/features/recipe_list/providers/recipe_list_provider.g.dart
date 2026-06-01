// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$recipeRepositoryHash() => r'00c7750fa534d6d7eb11283ce84bd09786b998fe';

/// See also [recipeRepository].
@ProviderFor(recipeRepository)
final recipeRepositoryProvider = AutoDisposeProvider<RecipeRepository>.internal(
  recipeRepository,
  name: r'recipeRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$recipeRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RecipeRepositoryRef = AutoDisposeProviderRef<RecipeRepository>;
String _$tagRepositoryHash() => r'f71d61698d3d899614e9ebb75d6c481daa925b5f';

/// See also [tagRepository].
@ProviderFor(tagRepository)
final tagRepositoryProvider = AutoDisposeProvider<TagRepository>.internal(
  tagRepository,
  name: r'tagRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$tagRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TagRepositoryRef = AutoDisposeProviderRef<TagRepository>;
String _$recipeListHash() => r'28965956f3509fedfa32c69518dd1859b9b7e014';

/// See also [recipeList].
@ProviderFor(recipeList)
final recipeListProvider = AutoDisposeStreamProvider<List<Recipe>>.internal(
  recipeList,
  name: r'recipeListProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$recipeListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RecipeListRef = AutoDisposeStreamProviderRef<List<Recipe>>;
String _$allTagsHash() => r'b16708b19d085e13bb8d4512000b9c08b1a02e30';

/// See also [allTags].
@ProviderFor(allTags)
final allTagsProvider = AutoDisposeStreamProvider<List<Tag>>.internal(
  allTags,
  name: r'allTagsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$allTagsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllTagsRef = AutoDisposeStreamProviderRef<List<Tag>>;
String _$allCategoriesHash() => r'efa6516a54068075e8bf64454775ad28bbae0cd0';

/// See also [allCategories].
@ProviderFor(allCategories)
final allCategoriesProvider =
    AutoDisposeStreamProvider<List<TagCategory>>.internal(
      allCategories,
      name: r'allCategoriesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allCategoriesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllCategoriesRef = AutoDisposeStreamProviderRef<List<TagCategory>>;
String _$recipeTagsForCardHash() => r'6ea95b5a0ebe8211503c4ed861758ed2f4413b49';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [recipeTagsForCard].
@ProviderFor(recipeTagsForCard)
const recipeTagsForCardProvider = RecipeTagsForCardFamily();

/// See also [recipeTagsForCard].
class RecipeTagsForCardFamily
    extends Family<AsyncValue<List<TagWithCategory>>> {
  /// See also [recipeTagsForCard].
  const RecipeTagsForCardFamily();

  /// See also [recipeTagsForCard].
  RecipeTagsForCardProvider call(int recipeId) {
    return RecipeTagsForCardProvider(recipeId);
  }

  @override
  RecipeTagsForCardProvider getProviderOverride(
    covariant RecipeTagsForCardProvider provider,
  ) {
    return call(provider.recipeId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'recipeTagsForCardProvider';
}

/// See also [recipeTagsForCard].
class RecipeTagsForCardProvider
    extends AutoDisposeFutureProvider<List<TagWithCategory>> {
  /// See also [recipeTagsForCard].
  RecipeTagsForCardProvider(int recipeId)
    : this._internal(
        (ref) => recipeTagsForCard(ref as RecipeTagsForCardRef, recipeId),
        from: recipeTagsForCardProvider,
        name: r'recipeTagsForCardProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$recipeTagsForCardHash,
        dependencies: RecipeTagsForCardFamily._dependencies,
        allTransitiveDependencies:
            RecipeTagsForCardFamily._allTransitiveDependencies,
        recipeId: recipeId,
      );

  RecipeTagsForCardProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.recipeId,
  }) : super.internal();

  final int recipeId;

  @override
  Override overrideWith(
    FutureOr<List<TagWithCategory>> Function(RecipeTagsForCardRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecipeTagsForCardProvider._internal(
        (ref) => create(ref as RecipeTagsForCardRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        recipeId: recipeId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<TagWithCategory>> createElement() {
    return _RecipeTagsForCardProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeTagsForCardProvider && other.recipeId == recipeId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, recipeId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RecipeTagsForCardRef
    on AutoDisposeFutureProviderRef<List<TagWithCategory>> {
  /// The parameter `recipeId` of this provider.
  int get recipeId;
}

class _RecipeTagsForCardProviderElement
    extends AutoDisposeFutureProviderElement<List<TagWithCategory>>
    with RecipeTagsForCardRef {
  _RecipeTagsForCardProviderElement(super.provider);

  @override
  int get recipeId => (origin as RecipeTagsForCardProvider).recipeId;
}

String _$searchQueryHash() => r'ce3be9c2b333fa07564684734de457031f91ca8b';

/// See also [SearchQuery].
@ProviderFor(SearchQuery)
final searchQueryProvider =
    AutoDisposeNotifierProvider<SearchQuery, String>.internal(
      SearchQuery.new,
      name: r'searchQueryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$searchQueryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SearchQuery = AutoDisposeNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
