import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/theme.dart';
import '../../recipe_list/providers/recipe_list_provider.dart';

class TagChipSelector extends ConsumerWidget {
  final List<int> selectedIds;
  final void Function(int) onToggle;

  const TagChipSelector({
    super.key,
    required this.selectedIds,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(allCategoriesProvider);
    final tagsAsync = ref.watch(allTagsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return categoriesAsync.when(
      data: (categories) => tagsAsync.when(
        data: (tags) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final cat in categories) ...[
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 6),
                child: Text(cat.nameZh,
                    style: GoogleFonts.notoSansSc(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.8,
                        color: FujiColors.textMuted)),
              ),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final tag in tags)
                    if (tag.categoryId == cat.id)
                      ChoiceChip(
                        label: Text(tag.nameZh,
                            style: GoogleFonts.notoSansSc(
                                fontSize: 12,
                                color: selectedIds.contains(tag.id)
                                    ? isDark
                                        ? FujiColors.textPrimary
                                        : FujiColors.lightTextPrimary
                                    : isDark
                                        ? FujiColors.textSecondary
                                        : FujiColors.textMuted)),
                        selected: selectedIds.contains(tag.id),
                        onSelected: (_) => onToggle(tag.id),
                        selectedColor: FujiColors.primary.withAlpha(isDark ? 40 : 60),
                        backgroundColor:
                            isDark ? FujiColors.surface : FujiColors.lightTagBg,
                        side: BorderSide(
                            color: selectedIds.contains(tag.id)
                                ? FujiColors.primary.withAlpha(80)
                                : FujiColors.border),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        visualDensity: VisualDensity.compact,
                      ),
                ],
              ),
            ],
          ],
        ),
        loading: () => const SizedBox.shrink(),
        error: (_, __) => const SizedBox.shrink(),
      ),
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}
