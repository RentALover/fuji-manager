import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/database/database.dart';
import '../../core/theme/theme.dart';
import '../../core/constants/recipe_enums.dart';
import '../../core/animations/app_animations.dart';
import 'widgets/recipe_card.dart';
import 'providers/recipe_list_provider.dart';
import 'providers/filter_provider.dart';

class RecipeListScreen extends ConsumerStatefulWidget {
  const RecipeListScreen({super.key});

  @override
  ConsumerState<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends ConsumerState<RecipeListScreen> {
  final _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recipesAsync = ref.watch(recipeListProvider);
    final filter = ref.watch(filterProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: true,
            backgroundColor:
                isDark ? FujiColors.background : const Color(0xFFFAF5EE),
            title: _isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    style: GoogleFonts.notoSansSc(
                      color: isDark
                          ? FujiColors.textPrimary
                          : FujiColors.background,
                    ),
                    decoration: InputDecoration(
                      hintText: '搜索配方...',
                      hintStyle: GoogleFonts.notoSansSc(
                        color: FujiColors.textMuted,
                      ),
                      border: InputBorder.none,
                    ),
                    onChanged: (q) =>
                        ref.read(searchQueryProvider.notifier).state = q,
                  )
                : Text('富士暗房',
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 22,
                      color: isDark
                          ? FujiColors.textPrimary
                          : FujiColors.background,
                    )),
            actions: [
              IconButton(
                icon: Icon(
                  _isSearching ? Icons.close : Icons.search,
                  color:
                      isDark ? FujiColors.textSecondary : FujiColors.textMuted,
                ),
                onPressed: () {
                  setState(() {
                    _isSearching = !_isSearching;
                    if (!_isSearching) {
                      _searchController.clear();
                      ref.read(searchQueryProvider.notifier).state = '';
                    }
                  });
                },
              ),
              IconButton(
                icon: Icon(Icons.filter_list,
                    color:
                        isDark ? FujiColors.textSecondary : FujiColors.textMuted),
                onPressed: () => _showFilterSheet(),
              ),
              PopupMenuButton(
                icon: Icon(Icons.more_horiz,
                    color:
                        isDark ? FujiColors.textSecondary : FujiColors.textMuted),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'import',
                    child: Row(
                      children: [
                        Icon(Icons.content_paste,
                            size: 20, color: FujiColors.primary),
                        const SizedBox(width: 12),
                        const Text('导入配方'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'settings',
                    child: Row(
                      children: [
                        Icon(Icons.settings_outlined,
                            size: 20, color: FujiColors.textSecondary),
                        const SizedBox(width: 12),
                        const Text('设置'),
                      ],
                    ),
                  ),
                ],
                onSelected: (v) {
                  if (v == 'import') context.push('/import');
                  if (v == 'settings') context.push('/settings');
                },
              ),
            ],
          ),
          // Active filter indicator
          if (filter.hasActiveFilters)
            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  children: [
                    Icon(Icons.filter_list,
                        size: 14, color: FujiColors.primary),
                    const SizedBox(width: 6),
                    Text('筛选已启用',
                        style: GoogleFonts.notoSansSc(
                            fontSize: 12,
                            color: FujiColors.primary,
                            fontWeight: FontWeight.w500)),
                    const Spacer(),
                    GestureDetector(
                      onTap: () =>
                          ref.read(filterProvider.notifier).clearAll(),
                      child: Text('清除',
                          style: GoogleFonts.notoSansSc(
                              fontSize: 12, color: FujiColors.accent)),
                    ),
                  ],
                ),
              ),
            ),
          recipesAsync.when(
            loading: () => const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => SliverFillRemaining(
              child: Center(child: Text('加载失败: $e')),
            ),
            data: (recipes) {
              if (recipes.isEmpty) {
                return SliverFillRemaining(
                  child: _EmptyState(isDark: isDark),
                );
              }
              return SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final recipe = recipes[index];
                      return _StaggeredCardItem(
                        index: index,
                        child: Slidable(
                          key: ValueKey('slidable_${recipe.id}'),
                          endActionPane: ActionPane(
                            motion: const ScrollMotion(),
                            children: [
                              SlidableAction(
                                onPressed: (_) => ref
                                    .read(recipeRepositoryProvider)
                                    .toggleFavorite(
                                        recipe.id, !recipe.isFavorite),
                                backgroundColor: FujiColors.favorite,
                                foregroundColor: Colors.black,
                                icon: recipe.isFavorite
                                    ? Icons.star_outline
                                    : Icons.star,
                                label:
                                    recipe.isFavorite ? '取消收藏' : '收藏',
                              ),
                              SlidableAction(
                                onPressed: (_) =>
                                    _confirmDelete(recipe),
                                backgroundColor: FujiColors.error,
                                foregroundColor: Colors.white,
                                icon: Icons.delete_outline,
                                label: '删除',
                              ),
                            ],
                          ),
                          child: RecipeCard(
                            recipe: recipe,
                            index: index,
                            onTap: () =>
                                context.push('/recipe/${recipe.id}'),
                          ),
                        ),
                      );
                    },
                    childCount: recipes.length,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/recipe/new'),
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      builder: (context) => const _FilterSheet(),
    );
  }

  void _confirmDelete(Recipe recipe) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('删除配方'),
        content: Text('确定要删除「${recipe.name}」吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              ref.read(recipeRepositoryProvider).delete(recipe.id);
              Navigator.of(context).pop();
            },
            style: TextButton.styleFrom(foregroundColor: FujiColors.error),
            child: const Text('删除'),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final bool isDark;

  const _EmptyState({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isDark ? FujiColors.border : const Color(0x1A000000),
                width: 2,
              ),
            ),
            child: Icon(Icons.photo_camera_outlined,
                size: 36,
                color:
                    isDark ? FujiColors.textMuted : FujiColors.textSecondary),
          ),
          const SizedBox(height: 20),
          Text('还没有配方',
              style: GoogleFonts.notoSansSc(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? FujiColors.textSecondary
                      : FujiColors.textMuted)),
          const SizedBox(height: 8),
          Text('点击右下角的 + 添加你的第一个配方',
              style: GoogleFonts.notoSansSc(
                  fontSize: 14, color: FujiColors.textMuted)),
        ],
      ),
    );
  }
}

class _FilterSheet extends ConsumerWidget {
  const _FilterSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(filterProvider);
    final notifier = ref.read(filterProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DraggableScrollableSheet(
      initialChildSize: 0.65,
      minChildSize: 0.4,
      maxChildSize: 0.85,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: ListView(
            controller: scrollController,
            children: [
              Row(
                children: [
                  Text('筛选',
                      style: GoogleFonts.dmSerifDisplay(
                          fontSize: 22,
                          color: isDark
                              ? FujiColors.textPrimary
                              : FujiColors.background)),
                  const Spacer(),
                  if (filter.hasActiveFilters)
                    TextButton(
                      onPressed: notifier.clearAll,
                      child: const Text('清除全部'),
                    ),
                ],
              ),
              const SizedBox(height: 16),

              // 收藏筛选
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('仅显示收藏',
                    style: GoogleFonts.notoSansSc(
                        color: isDark
                            ? FujiColors.textPrimary
                            : FujiColors.background)),
                value: filter.onlyFavorites,
                activeColor: FujiColors.favorite,
                onChanged: (_) => notifier.toggleFavorites(),
              ),
              const Divider(),

              // 胶片模拟筛选
              _FilterDropdown<String>(
                label: '胶片模拟',
                value: filter.filmSimulation,
                items: FilmSimulation.values
                    .map((e) => DropdownItem(value: e.name, label: e.label))
                    .toList(),
                onChanged: notifier.setFilmSimulation,
              ),

              // 相机型号筛选
              _FilterDropdown<String>(
                label: '相机型号',
                value: filter.cameraModel,
                items: const [
                  DropdownItem(value: null, label: '全部'),
                  DropdownItem(value: 'X-T3', label: 'X-T3'),
                  DropdownItem(value: 'X-T4', label: 'X-T4'),
                  DropdownItem(value: 'X-T5', label: 'X-T5'),
                  DropdownItem(value: 'X-T30', label: 'X-T30'),
                  DropdownItem(value: 'X-T30II', label: 'X-T30 II'),
                  DropdownItem(value: 'X-T30III', label: 'X-T30 III'),
                  DropdownItem(value: 'X-H1', label: 'X-H1'),
                  DropdownItem(value: 'X-H2', label: 'X-H2'),
                  DropdownItem(value: 'X-H2S', label: 'X-H2S'),
                  DropdownItem(value: 'X-S10', label: 'X-S10'),
                  DropdownItem(value: 'X-S20', label: 'X-S20'),
                  DropdownItem(value: 'X-Pro2', label: 'X-Pro2'),
                  DropdownItem(value: 'X-Pro3', label: 'X-Pro3'),
                  DropdownItem(value: 'X-E4', label: 'X-E4'),
                  DropdownItem(value: 'X100V', label: 'X100V'),
                  DropdownItem(value: 'X100VI', label: 'X100VI'),
                  DropdownItem(value: 'GFX50S', label: 'GFX 50S'),
                  DropdownItem(value: 'GFX100S', label: 'GFX 100S'),
                ],
                onChanged: notifier.setCameraModel,
                nullable: true,
              ),

              // 拍摄主题筛选
              _FilterDropdown<String>(
                label: '拍摄主题',
                value: filter.subjectTag,
                items: const [
                  DropdownItem(value: null, label: '全部'),
                  DropdownItem(value: '风光', label: '风光'),
                  DropdownItem(value: '人像', label: '人像'),
                  DropdownItem(value: '街头', label: '街头'),
                  DropdownItem(value: '静物', label: '静物'),
                  DropdownItem(value: '通用', label: '通用'),
                  DropdownItem(value: '黑白', label: '黑白'),
                  DropdownItem(value: '建筑', label: '建筑'),
                  DropdownItem(value: '美食', label: '美食'),
                  DropdownItem(value: '旅行', label: '旅行'),
                  DropdownItem(value: '夜景', label: '夜景'),
                  DropdownItem(value: '微距', label: '微距'),
                ],
                onChanged: notifier.setSubjectTag,
                nullable: true,
              ),

              // 天气/光线筛选
              _FilterDropdown<String>(
                label: '天气/光线',
                value: filter.weatherTag,
                items: const [
                  DropdownItem(value: null, label: '全部'),
                  DropdownItem(value: '晴天', label: '晴天'),
                  DropdownItem(value: '阴天', label: '阴天'),
                  DropdownItem(value: '雨天', label: '雨天'),
                  DropdownItem(value: '室内', label: '室内'),
                  DropdownItem(value: '黄昏', label: '黄昏'),
                  DropdownItem(value: '雪天', label: '雪天'),
                  DropdownItem(value: '强光', label: '强光'),
                  DropdownItem(value: '柔和光', label: '柔和光'),
                  DropdownItem(value: '清晨', label: '清晨'),
                  DropdownItem(value: '夜晚', label: '夜晚'),
                ],
                onChanged: notifier.setWeatherTag,
                nullable: true,
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }
}

class DropdownItem<T> {
  final T? value;
  final String label;

  const DropdownItem({this.value, required this.label});
}

class _FilterDropdown<T> extends StatelessWidget {
  final String label;
  final T? value;
  final List<DropdownItem<T?>> items;
  final void Function(T?) onChanged;
  final bool nullable;

  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.nullable = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<T?>(
        value: items.any((i) => i.value == value) ? value : null,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.notoSansSc(
              fontSize: 13, color: FujiColors.textMuted),
        ),
        style: GoogleFonts.notoSansSc(
            fontSize: 14,
            color: Theme.of(context).brightness == Brightness.dark
                ? FujiColors.textPrimary
                : FujiColors.background),
        items: items
            .map((item) => DropdownMenuItem<T?>(
                  value: item.value,
                  child: Text(item.label),
                ))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}

class _StaggeredCardItem extends StatefulWidget {
  final int index;
  final Widget child;

  const _StaggeredCardItem({required this.index, required this.child});

  @override
  State<_StaggeredCardItem> createState() => _StaggeredCardItemState();
}

class _StaggeredCardItemState extends State<_StaggeredCardItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    final delay = (widget.index * 35).clamp(0, 280);
    _opacity = CurvedAnimation(
      parent: _controller,
      curve: Interval(delay / 600, (delay + 260) / 600,
          curve: AppAnimations.iosEaseOut),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Interval(delay / 600, (delay + 300) / 600,
          curve: AppAnimations.iosEaseOut),
    ));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return FadeTransition(
          opacity: _opacity,
          child: SlideTransition(
            position: _slide,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}
