import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/theme.dart';
import 'core/theme/theme_provider.dart';
import 'core/router/router.dart';

class FujiApp extends ConsumerWidget {
  const FujiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeNotifierProvider);

    return MaterialApp.router(
      title: '富士暗房',
      debugShowCheckedModeBanner: false,
      theme: fujiLightTheme(),
      darkTheme: fujiDarkTheme(),
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
