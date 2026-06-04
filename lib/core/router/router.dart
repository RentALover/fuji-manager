import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../animations/app_animations.dart';

import '../../features/recipe_list/recipe_list_screen.dart';
import '../../features/recipe_detail/recipe_detail_screen.dart';
import '../../features/recipe_form/recipe_form_screen.dart';
import '../../features/favorites/favorites_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/import_export/import_screen.dart';
import '../../features/import_export/export_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'recipeList',
        pageBuilder: (context, state) => _fadePage(
          key: state.pageKey,
          child: const RecipeListScreen(),
        ),
      ),
      GoRoute(
        path: '/favorites',
        name: 'favorites',
        pageBuilder: (context, state) => _slideFromRight(
          key: state.pageKey,
          child: const FavoritesScreen(),
        ),
      ),
      GoRoute(
        path: '/recipe/new',
        name: 'recipeNew',
        pageBuilder: (context, state) => _slideFromBottom(
          key: state.pageKey,
          child: const RecipeFormScreen(),
        ),
      ),
      GoRoute(
        path: '/recipe/:id',
        name: 'recipeDetail',
        pageBuilder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return _slideFromRight(
            key: state.pageKey,
            child: RecipeDetailScreen(recipeId: id),
          );
        },
      ),
      GoRoute(
        path: '/recipe/:id/edit',
        name: 'recipeEdit',
        pageBuilder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return _slideFromBottom(
            key: state.pageKey,
            child: RecipeFormScreen(recipeId: id),
          );
        },
      ),
      GoRoute(
        path: '/import',
        name: 'import',
        pageBuilder: (context, state) => _slideFromBottom(
          key: state.pageKey,
          child: const ImportScreen(),
        ),
      ),
      GoRoute(
        path: '/export/:id',
        name: 'export',
        pageBuilder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return _slideFromBottom(
            key: state.pageKey,
            child: ExportScreen(recipeId: id),
          );
        },
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        pageBuilder: (context, state) => _slideFromRight(
          key: state.pageKey,
          child: const SettingsScreen(),
        ),
      ),
    ],
  );
});

Page _fadePage({required LocalKey key, required Widget child}) {
  return CustomTransitionPage(
    key: key,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: AppAnimations.iosEaseOut,
        ),
        child: child,
      );
    },
    transitionDuration: AppAnimations.fastTransition,
  );
}

Page _slideFromRight({required LocalKey key, required Widget child}) {
  return CustomTransitionPage(
    key: key,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppAnimations.iosEaseOut,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.04, 0),
          end: Offset.zero,
        ).animate(curved),
        child: FadeTransition(opacity: curved, child: child),
      );
    },
    transitionDuration: AppAnimations.pageTransition,
    reverseTransitionDuration: const Duration(milliseconds: 400),
  );
}

Page _slideFromBottom({required LocalKey key, required Widget child}) {
  return CustomTransitionPage(
    key: key,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppAnimations.iosEaseOut,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.1),
          end: Offset.zero,
        ).animate(curved),
        child: FadeTransition(opacity: curved, child: child),
      );
    },
    transitionDuration: AppAnimations.pageTransition,
    reverseTransitionDuration: const Duration(milliseconds: 400),
  );
}
