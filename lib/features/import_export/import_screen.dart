import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../main.dart';
import '../../core/theme/theme.dart';
import '../../data/repositories/import_export_service.dart';
import '../../data/repositories/tag_repository.dart';
import '../recipe_list/providers/recipe_list_provider.dart';

class ImportScreen extends ConsumerStatefulWidget {
  const ImportScreen({super.key});

  @override
  ConsumerState<ImportScreen> createState() => _ImportScreenState();
}

class _ImportScreenState extends ConsumerState<ImportScreen> {
  final _controller = TextEditingController();
  RecipeExportData? _previewData;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _parseInput() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    try {
      final tagRepo = TagRepository(ref.read(databaseProvider));
      final service = ImportExportService(tagRepo);
      final data = service.parseImport(text);
      setState(() { _previewData = data; _error = null; });
    } catch (e) {
      setState(() { _previewData = null; _error = '解析失败：$e'; });
    }
  }

  Future<void> _confirmImport() async {
    if (_previewData == null) return;
    try {
      final tagRepo = TagRepository(ref.read(databaseProvider));
      final service = ImportExportService(tagRepo);
      final companion = service.toRecipeCompanion(_previewData!);
      final tagIds = await service.resolveTagIds(_previewData!.tags);
      await ref.read(recipeRepositoryProvider).create(companion, tagIds);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('导入成功')),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('导入失败: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? FujiColors.surface : FujiColors.lightSurface;

    return Scaffold(
      appBar: AppBar(
        title: Text('导入配方',
            style: GoogleFonts.dmSerifDisplay(
              fontSize: 20,
              color: isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary,
            )),
        actions: [
          if (_previewData != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilledButton(
                onPressed: _confirmImport,
                style: FilledButton.styleFrom(
                  backgroundColor: FujiColors.primary,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('确认导入'),
              ),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (_previewData == null && _error == null) ...[
                Container(
                  width: 64, height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: FujiColors.border, width: 1.5),
                  ),
                  child: const Icon(Icons.content_paste, size: 28, color: FujiColors.primary),
                ),
                const SizedBox(height: 20),
                Text('粘贴配方 JSON 内容',
                    style: GoogleFonts.dmSerifDisplay(
                        fontSize: 18, color: isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary)),
                const SizedBox(height: 16),
                TextField(
                  controller: _controller,
                  maxLines: 10,
                  style: GoogleFonts.notoSansSc(fontSize: 14, color: isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary),
                  decoration: InputDecoration(
                    hintText: '将 JSON 文本粘贴到此处...',
                    hintStyle: GoogleFonts.notoSansSc(color: FujiColors.textMuted),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _parseInput,
                  icon: const Icon(Icons.search),
                  label: const Text('解析预览'),
                  style: FilledButton.styleFrom(
                    backgroundColor: FujiColors.primary,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ],
              if (_error != null) ...[
                const Icon(Icons.error_outline, size: 48, color: FujiColors.error),
                const SizedBox(height: 16),
                Text(_error!, style: GoogleFonts.notoSansSc(color: FujiColors.error)),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () => setState(() { _error = null; _previewData = null; }),
                  child: const Text('重试'),
                ),
              ],
              if (_previewData != null) ...[
                Icon(Icons.check_circle_outline, size: 48, color: FujiColors.success),
                const SizedBox(height: 16),
                Text('配方预览', style: GoogleFonts.dmSerifDisplay(fontSize: 22, color: isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: FujiColors.border),
                    color: bg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_previewData!.name, style: GoogleFonts.notoSansSc(fontSize: 17, fontWeight: FontWeight.w600, color: isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary)),
                      if (_previewData!.cameraModel.isNotEmpty)
                        Text(_previewData!.cameraModel, style: GoogleFonts.notoSansSc(color: FujiColors.primary)),
                      const SizedBox(height: 8),
                      Text('胶片模拟: ${_previewData!.filmSimulation}', style: GoogleFonts.notoSansSc(fontSize: 13, color: FujiColors.textSecondary)),
                      if (_previewData!.tags.isNotEmpty)
                        Text('标签: ${_previewData!.tags.join(", ")}', style: GoogleFonts.notoSansSc(fontSize: 13, color: FujiColors.textSecondary)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                OutlinedButton(
                  onPressed: () => setState(() { _previewData = null; }),
                  child: const Text('取消'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
