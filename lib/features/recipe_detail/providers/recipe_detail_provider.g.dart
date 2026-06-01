// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_detail_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$recipeByIdHash() => r'169eff74347cd3edb5700475b094ad37f9bdee14';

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

/// See also [recipeById].
@ProviderFor(recipeById)
const recipeByIdProvider = RecipeByIdFamily();

/// See also [recipeById].
class RecipeByIdFamily extends Family<AsyncValue<Recipe?>> {
  /// See also [recipeById].
  const RecipeByIdFamily();

  /// See also [recipeById].
  RecipeByIdProvider call(int id) {
    return RecipeByIdProvider(id);
  }

  @override
  RecipeByIdProvider getProviderOverride(
    covariant RecipeByIdProvider provider,
  ) {
    return call(provider.id);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'recipeByIdProvider';
}

/// See also [recipeById].
class RecipeByIdProvider extends AutoDisposeStreamProvider<Recipe?> {
  /// See also [recipeById].
  RecipeByIdProvider(int id)
    : this._internal(
        (ref) => recipeById(ref as RecipeByIdRef, id),
        from: recipeByIdProvider,
        name: r'recipeByIdProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$recipeByIdHash,
        dependencies: RecipeByIdFamily._dependencies,
        allTransitiveDependencies: RecipeByIdFamily._allTransitiveDependencies,
        id: id,
      );

  RecipeByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int id;

  @override
  Override overrideWith(
    Stream<Recipe?> Function(RecipeByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecipeByIdProvider._internal(
        (ref) => create(ref as RecipeByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<Recipe?> createElement() {
    return _RecipeByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeByIdProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RecipeByIdRef on AutoDisposeStreamProviderRef<Recipe?> {
  /// The parameter `id` of this provider.
  int get id;
}

class _RecipeByIdProviderElement
    extends AutoDisposeStreamProviderElement<Recipe?>
    with RecipeByIdRef {
  _RecipeByIdProviderElement(super.provider);

  @override
  int get id => (origin as RecipeByIdProvider).id;
}

String _$recipeTagsHash() => r'66cd195355ac1ed84c38f5ab8d0a936463c90b90';

/// See also [recipeTags].
@ProviderFor(recipeTags)
const recipeTagsProvider = RecipeTagsFamily();

/// See also [recipeTags].
class RecipeTagsFamily extends Family<AsyncValue<List<TagWithCategory>>> {
  /// See also [recipeTags].
  const RecipeTagsFamily();

  /// See also [recipeTags].
  RecipeTagsProvider call(int recipeId) {
    return RecipeTagsProvider(recipeId);
  }

  @override
  RecipeTagsProvider getProviderOverride(
    covariant RecipeTagsProvider provider,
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
  String? get name => r'recipeTagsProvider';
}

/// See also [recipeTags].
class RecipeTagsProvider
    extends AutoDisposeStreamProvider<List<TagWithCategory>> {
  /// See also [recipeTags].
  RecipeTagsProvider(int recipeId)
    : this._internal(
        (ref) => recipeTags(ref as RecipeTagsRef, recipeId),
        from: recipeTagsProvider,
        name: r'recipeTagsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$recipeTagsHash,
        dependencies: RecipeTagsFamily._dependencies,
        allTransitiveDependencies: RecipeTagsFamily._allTransitiveDependencies,
        recipeId: recipeId,
      );

  RecipeTagsProvider._internal(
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
    Stream<List<TagWithCategory>> Function(RecipeTagsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecipeTagsProvider._internal(
        (ref) => create(ref as RecipeTagsRef),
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
  AutoDisposeStreamProviderElement<List<TagWithCategory>> createElement() {
    return _RecipeTagsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeTagsProvider && other.recipeId == recipeId;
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
mixin RecipeTagsRef on AutoDisposeStreamProviderRef<List<TagWithCategory>> {
  /// The parameter `recipeId` of this provider.
  int get recipeId;
}

class _RecipeTagsProviderElement
    extends AutoDisposeStreamProviderElement<List<TagWithCategory>>
    with RecipeTagsRef {
  _RecipeTagsProviderElement(super.provider);

  @override
  int get recipeId => (origin as RecipeTagsProvider).recipeId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
