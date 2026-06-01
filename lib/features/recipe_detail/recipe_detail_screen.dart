import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/recipe_enums.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/theme.dart';
import '../../core/animations/app_animations.dart';
import '../../data/database/database.dart';
import '../../data/repositories/recipe_repository.dart';
import '../recipe_list/providers/recipe_list_provider.dart';
import 'providers/recipe_detail_provider.dart';
import 'widgets/parameter_section.dart';

class RecipeDetailScreen extends ConsumerStatefulWidget {
  final int recipeId;

  const RecipeDetailScreen({super.key, required this.recipeId});

  @override
  ConsumerState<RecipeDetailScreen> createState() =>
      _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends ConsumerState<RecipeDetailScreen>
    with TickerProviderStateMixin {
  late final AnimationController _fadeController;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final recipeAsync = ref.watch(recipeByIdProvider(widget.recipeId));

    return Scaffold(
      appBar: AppBar(
        title: Text('配方详情',
            style: GoogleFonts.dmSerifDisplay(
              fontSize: 20,
              color: isDark ? FujiColors.textPrimary : FujiColors.background,
            )),
        actions: [
          IconButton(
            icon: Icon(Icons.ios_share,
                color: isDark ? FujiColors.textSecondary : FujiColors.textMuted),
            onPressed: () => context.push('/export/${widget.recipeId}'),
          ),
          PopupMenuButton(
            icon: Icon(Icons.more_vert,
                color: isDark ? FujiColors.textSecondary : FujiColors.textMuted),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'edit',
                child: ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: const Text('编辑'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: const Icon(Icons.delete_outline,
                      color: FujiColors.error),
                  title: const Text('删除',
                      style: TextStyle(color: FujiColors.error)),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
            onSelected: (v) {
              if (v == 'edit') {
                context.push('/recipe/${widget.recipeId}/edit');
              } else if (v == 'delete') {
                _confirmDelete();
              }
            },
          ),
        ],
      ),
      body: recipeAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('加载失败: $e')),
        data: (recipe) {
          if (recipe == null) {
            return const Center(child: Text('配方不存在'));
          }
          return FadeTransition(
            opacity: _fadeController,
            child: _buildContent(recipe),
          );
        },
      ),
    );
  }

  Widget _buildContent(Recipe recipe) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final repo = ref.read(recipeRepositoryProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
      children: [
        // 头部
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name,
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 28,
                      height: 1.2,
                      color: isDark
                          ? FujiColors.textPrimary
                          : FujiColors.background,
                    ),
                  ),
                  if (recipe.cameraModel.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      recipe.cameraModel,
                      style: GoogleFonts.notoSansSc(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: FujiColors.primary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            _SpringFavoriteButton(
              isFavorite: recipe.isFavorite,
              onTap: () => repo.toggleFavorite(recipe.id, !recipe.isFavorite),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // 胶片模拟 — 主卡片
        _SimulationHero(recipe: recipe, isDark: isDark),
        const SizedBox(height: 14),

        // 颗粒与色彩效果
        ParameterSection(
          title: '颗粒与色彩效果',
          titleColor: const Color(0xFFC8A070),
          children: [
            _Row(label: '颗粒效果',
                value: _enumLabel(GrainEffect.values, recipe.grainEffect)),
            if (recipe.grainSize != null)
              _Row(label: '颗粒大小',
                  value: _enumLabel(GrainSize.values, recipe.grainSize!)),
            _Row(label: '色彩效果',
                value: _enumLabel(ColorChromeEffect.values, recipe.colorChromeEffect)),
            _Row(label: '彩色FX蓝色',
                value: _enumLabel(ColorChromeEffect.values, recipe.colorChromeFxBlue)),
          ],
        ),
        const SizedBox(height: 12),

        // 白平衡
        ParameterSection(
          title: '白平衡',
          titleColor: const Color(0xFF88A8C8),
          children: [
            _Row(
              label: '模式',
              value:
                  '${_enumLabel(WhiteBalance.values, recipe.whiteBalance)}${recipe.wbKelvin != null ? " (${recipe.wbKelvin}K)" : ""}',
            ),
            if (recipe.wbShiftR != 0 || recipe.wbShiftB != 0)
              _Row(
                  label: '偏移',
                  value:
                      'R: ${_signed(recipe.wbShiftR)}  B: ${_signed(recipe.wbShiftB)}'),
          ],
        ),
        const SizedBox(height: 12),

        // 动态范围
        ParameterSection(
          title: '动态范围',
          titleColor: const Color(0xFFA0B898),
          children: [
            _Row(label: '动态范围',
                value: _enumLabel(DynamicRange.values, recipe.dynamicRange)),
            _Row(label: 'D范围优先级',
                value: _enumLabel(DRangePriority.values, recipe.dRangePriority)),
          ],
        ),
        const SizedBox(height: 12),

        // 色调曲线
        ParameterSection(
          title: '色调曲线',
          titleColor: const Color(0xFFB8A088),
          children: [
            _Row(label: '高光',
                value: _signed(recipe.highlightTone)),
            _Row(label: '阴影',
                value: _signed(recipe.shadowTone)),
          ],
        ),
        const SizedBox(height: 12),

        // 图像调整
        ParameterSection(
          title: '图像调整',
          titleColor: const Color(0xFFA8B0C0),
          children: [
            _Row(label: '色彩', value: _signed(recipe.color)),
            _Row(label: '锐度', value: _signed(recipe.sharpness)),
            _Row(label: '高ISO降噪', value: _signed(recipe.highIsoNr)),
          ],
        ),

        // 高级参数
        if (recipe.clarity != null || recipe.portraitEnhancement != null) ...[
          const SizedBox(height: 12),
          ParameterSection(
            title: '高级参数',
            titleColor: FujiColors.primary,
            children: [
              if (recipe.clarity != null)
                _Row(label: '清晰度', value: '${recipe.clarity}'),
              if (recipe.portraitEnhancement != null)
                _Row(
                    label: '肖像增强',
                    value: _enumLabel(PortraitEnhancement.values,
                        recipe.portraitEnhancement!)),
            ],
          ),
        ],

        // 标签
        _TagsBlock(recipeId: recipe.id),

        // 备注
        if (recipe.notes.isNotEmpty) ...[
          const SizedBox(height: 16),
          ParameterSection(
            title: '备注',
            titleColor: FujiColors.primary,
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  recipe.notes,
                  style: GoogleFonts.notoSansSc(
                    fontSize: 15,
                    height: 1.6,
                    color: isDark
                        ? FujiColors.textPrimary
                        : FujiColors.background,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  TextStyle get _labelStyle => GoogleFonts.notoSansSc(
      fontSize: 13,
      color: FujiColors.textMuted,
      fontWeight: FontWeight.w500);

  TextStyle _valueStyle(BuildContext context) => GoogleFonts.notoSansSc(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Theme.of(context).colorScheme.onSurface);

  String _signed(int v) => v > 0 ? '+$v' : '$v';

  String _enumLabel<T extends Enum>(List<T> values, String name) {
    try {
      final e = values.firstWhere((e) => e.name == name);
      if (e is FilmSimulation) return e.label;
      if (e is GrainEffect) return e.label;
      if (e is GrainSize) return e.label;
      if (e is ColorChromeEffect) return e.label;
      if (e is WhiteBalance) return e.label;
      if (e is DynamicRange) return e.label;
      if (e is DRangePriority) return e.label;
      if (e is PortraitEnhancement) return e.label;
      return name;
    } catch (_) {
      return name;
    }
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('删除配方'),
        content: const Text('确定要删除这个配方吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: FujiColors.error),
            child: const Text('删除'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await ref.read(recipeRepositoryProvider).delete(widget.recipeId);
      if (mounted) context.pop();
    }
  }
}

// 胶片模拟 Hero 卡片
class _SimulationHero extends StatelessWidget {
  final Recipe recipe;
  final bool isDark;

  const _SimulationHero({required this.recipe, required this.isDark});

  Color get _simColor {
    switch (recipe.filmSimulation) {
      case 'CLASSIC_CHROME':
        return const Color(0xFF7BA0C0);
      case 'CLASSIC_NEG':
        return const Color(0xFF8BA888);
      case 'VELVIA':
        return const Color(0xFFD08878);
      case 'ASTIA':
        return const Color(0xFFC8A0B0);
      case 'PROVIA':
        return const Color(0xFF8BB8D0);
      case 'ETERNA':
        return const Color(0xFF8898B8);
      default:
        return FujiColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final simLabel = _enumLabel(FilmSimulation.values, recipe.filmSimulation);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: FujiColors.border, width: 0.5),
        gradient: LinearGradient(
          colors: [
            _simColor.withAlpha(30),
            _simColor.withAlpha(10),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          // 左侧色块指示器
          Container(
            width: 4,
            height: 36,
            decoration: BoxDecoration(
              color: _simColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('胶片模拟',
                  style: GoogleFonts.notoSansSc(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.2,
                      color: FujiColors.textMuted)),
              const SizedBox(height: 4),
              Text(simLabel,
                  style: GoogleFonts.notoSansSc(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? FujiColors.textPrimary
                          : FujiColors.background)),
            ],
          ),
        ],
      ),
    );
  }

  String _enumLabel<T extends Enum>(List<T> values, String name) {
    try {
      final e = values.firstWhere((e) => e.name == name);
      if (e is FilmSimulation) return e.label;
      return name;
    } catch (_) {
      return name;
    }
  }
}

class _TagsBlock extends ConsumerStatefulWidget {
  final int recipeId;

  const _TagsBlock({required this.recipeId});

  @override
  ConsumerState<_TagsBlock> createState() => _TagsBlockState();
}

class _TagsBlockState extends ConsumerState<_TagsBlock> {
  List<TagWithCategory> _tags = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(tagRepositoryProvider);
    final result = await repo.getTagsForRecipe(widget.recipeId);
    if (mounted) setState(() => _tags = result);
  }

  @override
  Widget build(BuildContext context) {
    if (_tags.isEmpty) return const SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        const SizedBox(height: 12),
        ParameterSection(
          title: '标签',
          titleColor: FujiColors.primary,
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                children: _tags
                    .map((t) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: isDark
                                ? FujiColors.primary.withAlpha(25)
                                : const Color(0xFFF0E8D0),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: FujiColors.primary.withAlpha(50),
                                width: 0.5),
                          ),
                          child: Text(
                            '${t.categoryName} · ${t.tag.nameZh}',
                            style: GoogleFonts.notoSansSc(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: FujiColors.primary),
                          ),
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;

  const _Row({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(label,
                style: GoogleFonts.notoSansSc(
                    fontSize: 13,
                    color: FujiColors.textMuted,
                    fontWeight: FontWeight.w500)),
          ),
          Text(value,
              style: GoogleFonts.notoSansSc(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurface)),
        ],
      ),
    );
  }
}

class _SpringFavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const _SpringFavoriteButton({required this.isFavorite, required this.onTap});

  @override
  State<_SpringFavoriteButton> createState() => _SpringFavoriteButtonState();
}

class _SpringFavoriteButtonState extends State<_SpringFavoriteButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppAnimations.springDuration,
    );
    AppAnimations.springBounce(_controller);
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    _controller.reset();
    AppAnimations.springBounce(_controller);
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: _controller.value.clamp(0.0, 1.5),
      child: IconButton(
        icon: Icon(
          widget.isFavorite
              ? Icons.star_rounded
              : Icons.star_outline_rounded,
          color: widget.isFavorite ? FujiColors.favorite : FujiColors.textMuted,
          size: 28,
        ),
        onPressed: _handleTap,
      ),
    );
  }
}
