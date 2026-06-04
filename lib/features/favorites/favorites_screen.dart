import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/theme.dart';
import '../../widgets/staggered_card_item.dart';
import '../recipe_list/providers/recipe_list_provider.dart';
import '../recipe_list/providers/favorite_recipes_provider.dart';
import '../recipe_list/widgets/recipe_card.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipesAsync = ref.watch(favoriteRecipesProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('收藏配方',
            style: GoogleFonts.dmSerifDisplay(
              fontSize: 20,
              color: isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary,
            )),
      ),
      body: recipesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('加载失败: $e')),
        data: (recipes) {
          if (recipes.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: FujiColors.favorite.withAlpha(60),
                        width: 2,
                      ),
                    ),
                    child: Icon(Icons.star_outline_rounded,
                        size: 32, color: FujiColors.favorite),
                  ),
                  const SizedBox(height: 20),
                  Text('还没有收藏的配方',
                      style: GoogleFonts.notoSansSc(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? FujiColors.textSecondary
                            : FujiColors.textMuted,
                      )),
                  const SizedBox(height: 8),
                  Text('在配方详情中点击星标来收藏',
                      style: GoogleFonts.notoSansSc(
                        fontSize: 14,
                        color: FujiColors.textMuted,
                      )),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
            itemCount: recipes.length,
            itemBuilder: (context, index) => Slidable(
              endActionPane: ActionPane(
                motion: const ScrollMotion(),
                children: [
                  SlidableAction(
                    onPressed: (_) {
                      final recipe = recipes[index];
                      ref
                          .read(recipeRepositoryProvider)
                          .toggleFavorite(recipe.id, false);
                    },
                    backgroundColor: FujiColors.favorite,
                    foregroundColor: Colors.black,
                    icon: Icons.star_outline,
                    label: '取消收藏',
                  ),
                ],
              ),
              child: StaggeredCardItem(
                index: index,
                child: RecipeCard(
                  recipe: recipes[index],
                  index: index,
                  onTap: () => context.push('/recipe/${recipes[index].id}'),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
