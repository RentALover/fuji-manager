import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/database/database.dart';
import '../../../core/theme/theme.dart';
import '../../../core/constants/recipe_enums.dart';
import '../../../core/animations/app_animations.dart';
import '../providers/recipe_list_provider.dart';

class RecipeCard extends ConsumerWidget {
  final Recipe recipe;
  final VoidCallback onTap;
  final int index;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
    this.index = 0,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = isDark ? FujiColors.surface : const Color(0xFFF5F0E6);
    final filmSim = _getSimInfo(recipe.filmSimulation);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _ScaleOnPress(
        onTap: onTap,
        child: Material(
          color: surface,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isDark ? FujiColors.border : const Color(0x1A000000),
                width: 0.5,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _FilmStripHeader(filmSim: filmSim, isDark: isDark),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              recipe.name,
                              style: GoogleFonts.notoSansSc(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? FujiColors.textPrimary
                                    : FujiColors.background,
                                height: 1.3,
                              ),
                            ),
                          ),
                          if (recipe.isFavorite)
                            _SpringIcon(
                              child: Icon(Icons.star_rounded,
                                  size: 20, color: FujiColors.favorite),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          if (recipe.cameraModel.isNotEmpty) ...[
                            _MetaBadge(
                              icon: Icons.camera_alt_outlined,
                              label: recipe.cameraModel,
                              color: FujiColors.primary,
                            ),
                            const SizedBox(width: 10),
                          ],
                          _MetaBadge(
                            icon: Icons.movie_filter_outlined,
                            label: filmSim.shortLabel,
                            color: _colorForSim(recipe.filmSimulation),
                          ),
                        ],
                      ),
                      _TagsRow(recipeId: recipe.id, isDark: isDark),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _SimInfo _getSimInfo(String name) {
    try {
      final fs = FilmSimulation.values.firstWhere((e) => e.name == name);
      return _SimInfo(fs.shortLabel, fs.label);
    } catch (_) {
      return _SimInfo(name, name);
    }
  }

  Color _colorForSim(String name) {
    switch (name) {
      case 'CLASSIC_CHROME':
        return const Color(0xFF7BA0C0);
      case 'CLASSIC_NEG':
        return const Color(0xFF8BA888);
      case 'REALA_ACE':
        return const Color(0xFFC8A888);
      case 'PROVIA':
        return const Color(0xFF8BB8D0);
      case 'VELVIA':
        return const Color(0xFFD08878);
      case 'ASTIA':
        return const Color(0xFFC8A0B0);
      case 'ETERNA':
        return const Color(0xFF8898B8);
      case 'ACROS':
      case 'ACROS_YE':
      case 'ACROS_R':
      case 'ACROS_G':
        return const Color(0xFF909090);
      default:
        return FujiColors.primary;
    }
  }
}

/// iOS 风格按压缩放
class _ScaleOnPress extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _ScaleOnPress({required this.child, required this.onTap});

  @override
  State<_ScaleOnPress> createState() => _ScaleOnPressState();
}

class _ScaleOnPressState extends State<_ScaleOnPress>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppAnimations.springDuration,
    );
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails d) {
    final sim = SpringSimulation(
      AppAnimations.lightSpring, _controller.value, 0.97, 0.0,
    );
    _controller.animateWith(sim);
  }

  void _onTapUp(TapUpDetails d) {
    final sim = SpringSimulation(
      AppAnimations.lightSpring, _controller.value, 1.0, 0.0,
    );
    _controller.animateWith(sim);
    widget.onTap();
  }

  void _onTapCancel() {
    final sim = SpringSimulation(
      AppAnimations.lightSpring, _controller.value, 1.0, 0.0,
    );
    _controller.animateWith(sim);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: Transform.scale(
        scale: _controller.isAnimating ? _controller.value : (_isPressed ? 0.97 : 1.0),
        child: widget.child,
      ),
    );
  }
}

/// iOS 风格弹性弹出图标
class _SpringIcon extends StatefulWidget {
  final Widget child;
  const _SpringIcon({required this.child});

  @override
  State<_SpringIcon> createState() => _SpringIconState();
}

class _SpringIconState extends State<_SpringIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppAnimations.springDuration,
    );
    // 入场弹跳
    AppAnimations.springBounce(_controller);
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: _controller.value.clamp(0.0, 1.5),
      child: widget.child,
    );
  }
}

class _SimInfo {
  final String shortLabel;
  final String label;
  _SimInfo(this.shortLabel, this.label);
}

class _MetaBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _MetaBadge({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: color.withAlpha(200)),
        const SizedBox(width: 4),
        Text(
          label,
          style: GoogleFonts.notoSansSc(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: color.withAlpha(220),
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}

class _FilmStripHeader extends StatelessWidget {
  final _SimInfo filmSim;
  final bool isDark;

  const _FilmStripHeader({required this.filmSim, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 5,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFD0A060),
            const Color(0xFFD0A060).withAlpha(120),
            const Color(0xFFD0A060).withAlpha(50),
          ],
          stops: const [0.0, 0.6, 1.0],
        ),
      ),
    );
  }
}

class _TagsRow extends ConsumerStatefulWidget {
  final int recipeId;
  final bool isDark;

  const _TagsRow({required this.recipeId, required this.isDark});

  @override
  ConsumerState<_TagsRow> createState() => _TagsRowState();
}

class _TagsRowState extends ConsumerState<_TagsRow> {
  List<Tag> _tags = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant _TagsRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.recipeId != widget.recipeId) _load();
  }

  Future<void> _load() async {
    final repo = ref.read(tagRepositoryProvider);
    final result = await repo.getTagsForRecipe(widget.recipeId);
    if (mounted) setState(() => _tags = result.map((t) => t.tag).toList());
  }

  @override
  Widget build(BuildContext context) {
    if (_tags.isEmpty) return const SizedBox.shrink();

    final displayTags = _tags.take(5).toList();
    final overflow = _tags.length - displayTags.length;

    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Wrap(
        spacing: 6,
        runSpacing: 4,
        children: [
          ...displayTags.map((tag) => Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: widget.isDark
                      ? FujiColors.surface
                      : const Color(0xFFE8E2D6),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  tag.nameZh,
                  style: GoogleFonts.notoSansSc(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: widget.isDark
                        ? FujiColors.textSecondary
                        : FujiColors.textMuted,
                  ),
                ),
              )),
          if (overflow > 0)
            Text(
              '+$overflow',
              style: GoogleFonts.notoSansSc(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: FujiColors.primary,
              ),
            ),
        ],
      ),
    );
  }
}
