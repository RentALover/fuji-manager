import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../main.dart';
import '../../core/theme/theme.dart';
import '../../data/database/database.dart';
import '../../data/repositories/import_export_service.dart';
import '../../data/repositories/tag_repository.dart';
import '../recipe_list/providers/recipe_list_provider.dart';

class ExportScreen extends ConsumerStatefulWidget {
  final int recipeId;

  const ExportScreen({super.key, required this.recipeId});

  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends ConsumerState<ExportScreen> {
  Recipe? _recipe;
  List<String> _tagNames = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(recipeRepositoryProvider);
    final tagRepo = ref.read(tagRepositoryProvider);
    final recipe = await repo.getById(widget.recipeId);
    if (recipe != null && mounted) {
      final tags = await tagRepo.getTagsForRecipe(widget.recipeId);
      setState(() {
        _recipe = recipe;
        _tagNames = tags.map((t) => t.tag.nameZh).toList();
        _loading = false;
      });
    }
  }

  Future<void> _export() async {
    if (_recipe == null) return;

    final tagRepo = TagRepository(ref.read(databaseProvider));
    final service = ImportExportService(tagRepo);
    final jsonString = service.exportToJsonString(_recipe!, _tagNames);

    final dir = await getTemporaryDirectory();
    final file = File(
        '${dir.path}/fuji_recipe_${_recipe!.name.replaceAll(RegExp(r'\s+'), '_')}.json');
    await file.writeAsString(jsonString);

    await Share.shareXFiles(
      [XFile(file.path)],
      subject: '${_recipe!.name} - 富士暗房',
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: Text('导出配方', style: GoogleFonts.dmSerifDisplay(fontSize: 20))),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('导出配方',
            style: GoogleFonts.dmSerifDisplay(
              fontSize: 20,
              color: isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary,
            )),
      ),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: FujiColors.primary.withAlpha(60), width: 2),
                ),
                child: const Icon(Icons.ios_share, size: 36, color: FujiColors.primary),
              ),
              const SizedBox(height: 24),
              Text('导出「${_recipe!.name}」',
                  style: GoogleFonts.dmSerifDisplay(
                      fontSize: 22,
                      color: isDark ? FujiColors.textPrimary : FujiColors.lightTextPrimary)),
              const SizedBox(height: 12),
              Text('将配方导出为 JSON 文件\n可分享给其他用户或备份',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.notoSansSc(
                      fontSize: 14, height: 1.6, color: FujiColors.textSecondary)),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: _export,
                icon: const Icon(Icons.share),
                label: const Text('分享/导出'),
                style: FilledButton.styleFrom(
                  backgroundColor: FujiColors.primary,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
