import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/recipe_enums.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/theme.dart';
import '../recipe_list/providers/recipe_list_provider.dart';
import 'providers/recipe_form_notifier.dart';
import 'widgets/enum_dropdown_field.dart';
import 'widgets/slider_field.dart';
import 'widgets/wb_shift_picker.dart';
import 'widgets/tag_chip_selector.dart';

class RecipeFormScreen extends ConsumerStatefulWidget {
  final int? recipeId;

  const RecipeFormScreen({super.key, this.recipeId});

  @override
  ConsumerState<RecipeFormScreen> createState() => _RecipeFormScreenState();
}

class _RecipeFormScreenState extends ConsumerState<RecipeFormScreen>
    with TickerProviderStateMixin {
  late final AnimationController _fadeController;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeController.forward();
    if (widget.recipeId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadRecipe(widget.recipeId!);
      });
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _loadRecipe(int id) async {
    final repo = ref.read(recipeRepositoryProvider);
    final recipe = await repo.getById(id);
    if (recipe != null && mounted) {
      final tagIds = await repo.watchTagIds(id).first;
      ref
          .read(recipeFormNotifierProvider.notifier)
          .initForEdit(recipe, tagIds);
    }
  }

  Future<void> _save() async {
    final notifier = ref.read(recipeFormNotifierProvider.notifier);
    final error = notifier.validate();
    if (error != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    final state = ref.read(recipeFormNotifierProvider);
    final repo = ref.read(recipeRepositoryProvider);

    try {
      if (state.editingId != null) {
        await repo.update(
            state.editingId!, state.toUpdateCompanion(), state.selectedTagIds);
      } else {
        await repo.create(state.toCompanion(), state.selectedTagIds);
      }
      if (mounted) context.pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('保存失败: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(recipeFormNotifierProvider);
    final notifier = ref.read(recipeFormNotifierProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(state.editingId != null ? '编辑配方' : '新建配方',
            style: GoogleFonts.dmSerifDisplay(
              fontSize: 20,
              color: isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary,
            )),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton(
              onPressed: _save,
              style: FilledButton.styleFrom(
                backgroundColor: FujiColors.primary,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('保存'),
            ),
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeController,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
          children: [
            // 基本设置
            _SectionHeader(title: '基本设置', icon: Icons.tune),
            TextFormField(
              initialValue: state.name,
              style: GoogleFonts.notoSansSc(
                  color:
                      isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary,
                  fontSize: 15),
              decoration: const InputDecoration(
                labelText: '配方名称 *',
                hintText: '例如：经典负片风光',
              ),
              onChanged: notifier.setName,
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: state.cameraModel,
              style: GoogleFonts.notoSansSc(
                  color:
                      isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary,
                  fontSize: 15),
              decoration: const InputDecoration(
                labelText: '相机型号',
                hintText: '例如：X-T5',
              ),
              onChanged: notifier.setCameraModel,
            ),
            const SizedBox(height: 20),

            // 胶片模拟
            _SectionHeader(title: '胶片模拟', icon: Icons.movie_filter_outlined),
            EnumDropdownField<FilmSimulation>(
              label: '胶片模拟',
              value: state.filmSimulation,
              values: FilmSimulation.values,
              labelFn: (e) => e.label,
              onChanged: notifier.setFilmSimulation,
            ),
            const SizedBox(height: 18),

            // 颗粒与色彩效果
            _SectionHeader(title: '颗粒与色彩效果', icon: Icons.grain),
            EnumDropdownField<GrainEffect>(
              label: '颗粒效果',
              value: state.grainEffect,
              values: GrainEffect.values,
              labelFn: (e) => e.label,
              onChanged: notifier.setGrainEffect,
            ),
            const SizedBox(height: 12),
            EnumDropdownField<GrainSize>(
              label: '颗粒大小',
              value: state.grainSize,
              values: GrainSize.values,
              labelFn: (e) => e.label,
              onChanged: (v) => notifier.setGrainSize(v),
            ),
            const SizedBox(height: 12),
            EnumDropdownField<ColorChromeEffect>(
              label: '色彩效果',
              value: state.colorChromeEffect,
              values: ColorChromeEffect.values,
              labelFn: (e) => e.label,
              onChanged: notifier.setColorChromeEffect,
            ),
            const SizedBox(height: 12),
            EnumDropdownField<ColorChromeEffect>(
              label: '彩色FX蓝色',
              value: state.colorChromeFxBlue,
              values: ColorChromeEffect.values,
              labelFn: (e) => e.label,
              onChanged: notifier.setColorChromeFxBlue,
            ),
            const SizedBox(height: 18),

            // 白平衡
            _SectionHeader(title: '白平衡', icon: Icons.wb_sunny_outlined),
            EnumDropdownField<WhiteBalance>(
              label: '白平衡',
              value: state.whiteBalance,
              values: WhiteBalance.values,
              labelFn: (e) => e.label,
              onChanged: notifier.setWhiteBalance,
            ),
            if (state.isKelvin) ...[
              const SizedBox(height: 12),
              SliderField(
                label: '色温',
                value: state.wbKelvin.toDouble(),
                min: AppConstants.kelvinMin.toDouble(),
                max: AppConstants.kelvinMax.toDouble(),
                divisions:
                    (AppConstants.kelvinMax - AppConstants.kelvinMin) ~/ 100,
                onChanged: (v) => notifier.setWbKelvin(v.round()),
                valueLabel: '${state.wbKelvin}K',
              ),
            ],
            const SizedBox(height: 12),
            WbShiftPicker(
              enabled: state.wbShiftEnabled,
              r: state.wbShiftR,
              b: state.wbShiftB,
              onChanged: (r, b) => notifier.setWbShift(r, b),
              onToggle: notifier.toggleWbShift,
            ),
            const SizedBox(height: 18),

            // 动态范围
            _SectionHeader(title: '动态范围', icon: Icons.contrast),
            EnumDropdownField<DynamicRange>(
              label: '动态范围',
              value: state.dynamicRange,
              values: DynamicRange.values,
              labelFn: (e) => e.label,
              onChanged: notifier.setDynamicRange,
            ),
            const SizedBox(height: 12),
            EnumDropdownField<DRangePriority>(
              label: 'D范围优先级',
              value: state.dRangePriority,
              values: DRangePriority.values,
              labelFn: (e) => e.label,
              onChanged: notifier.setDRangePriority,
            ),
            const SizedBox(height: 18),

            // 色调曲线
            _SectionHeader(title: '色调曲线', icon: Icons.show_chart),
            SliderField(
              label: '高光色调',
              value: state.highlightTone.toDouble(),
              min: AppConstants.toneCurveMin.toDouble(),
              max: AppConstants.toneCurveMax.toDouble(),
              divisions: AppConstants.toneCurveMax - AppConstants.toneCurveMin,
              onChanged: (v) => notifier.setHighlightTone(v.round()),
              valueLabel:
                  '${state.highlightTone > 0 ? "+" : ""}${state.highlightTone}',
            ),
            const SizedBox(height: 12),
            SliderField(
              label: '阴影色调',
              value: state.shadowTone.toDouble(),
              min: AppConstants.toneCurveMin.toDouble(),
              max: AppConstants.toneCurveMax.toDouble(),
              divisions: AppConstants.toneCurveMax - AppConstants.toneCurveMin,
              onChanged: (v) => notifier.setShadowTone(v.round()),
              valueLabel:
                  '${state.shadowTone > 0 ? "+" : ""}${state.shadowTone}',
            ),
            const SizedBox(height: 18),

            // 图像调整
            _SectionHeader(title: '图像调整', icon: Icons.photo_filter),
            SliderField(
              label: '色彩',
              value: state.color.toDouble(),
              min: AppConstants.imageAdjustMin.toDouble(),
              max: AppConstants.imageAdjustMax.toDouble(),
              divisions: AppConstants.imageAdjustMax - AppConstants.imageAdjustMin,
              onChanged: (v) => notifier.setColor(v.round()),
              valueLabel: '${state.color > 0 ? "+" : ""}${state.color}',
            ),
            const SizedBox(height: 12),
            SliderField(
              label: '锐度',
              value: state.sharpness.toDouble(),
              min: AppConstants.imageAdjustMin.toDouble(),
              max: AppConstants.imageAdjustMax.toDouble(),
              divisions: AppConstants.imageAdjustMax - AppConstants.imageAdjustMin,
              onChanged: (v) => notifier.setSharpness(v.round()),
              valueLabel:
                  '${state.sharpness > 0 ? "+" : ""}${state.sharpness}',
            ),
            const SizedBox(height: 12),
            SliderField(
              label: '高ISO降噪',
              value: state.highIsoNr.toDouble(),
              min: AppConstants.imageAdjustMin.toDouble(),
              max: AppConstants.imageAdjustMax.toDouble(),
              divisions: AppConstants.imageAdjustMax - AppConstants.imageAdjustMin,
              onChanged: (v) => notifier.setHighIsoNr(v.round()),
              valueLabel: '${state.highIsoNr > 0 ? "+" : ""}${state.highIsoNr}',
            ),

            // 高级参数
            const SizedBox(height: 18),
            _SectionHeader(
              title: '高级参数',
              icon: Icons.tune,
              trailing: InkWell(
                onTap: notifier.toggleAdvanced,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  child: Text(state.showAdvanced ? '收起' : '展开',
                      style: GoogleFonts.notoSansSc(
                          fontSize: 13, color: FujiColors.primary)),
                ),
              ),
            ),
            if (state.showAdvanced) ...[
              SliderField(
                label: '清晰度',
                value: (state.clarity ?? AppConstants.clarityDefault).toDouble(),
                min: AppConstants.clarityMin.toDouble(),
                max: AppConstants.clarityMax.toDouble(),
                divisions: AppConstants.clarityMax - AppConstants.clarityMin,
                onChanged: (v) => notifier.setClarity(v.round()),
                valueLabel: '${state.clarity ?? 0}',
              ),
              const SizedBox(height: 12),
              EnumDropdownField<PortraitEnhancement>(
                label: '肖像增强电平',
                value: state.portraitEnhancement,
                values: PortraitEnhancement.values,
                labelFn: (e) => e.label,
                onChanged: notifier.setPortraitEnhancement,
                nullable: true,
              ),
            ],
            const SizedBox(height: 18),

            // 标签
            _SectionHeader(title: '标签', icon: Icons.label_outline),
            TagChipSelector(
              selectedIds: state.selectedTagIds,
              onToggle: notifier.toggleTag,
            ),
            const SizedBox(height: 18),

            // 备注
            _SectionHeader(title: '备注', icon: Icons.edit_note),
            TextFormField(
              initialValue: state.notes,
              style: GoogleFonts.notoSansSc(
                  color:
                      isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary,
                  fontSize: 15,
                  height: 1.6),
              decoration: const InputDecoration(
                hintText: '拍摄技巧、曝光补偿、构图建议...',
              ),
              maxLines: 5,
              onChanged: notifier.setNotes,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget? trailing;

  const _SectionHeader({
    required this.title,
    required this.icon,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 16, color: FujiColors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.notoSansSc(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
                color: FujiColors.primary,
              ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
