import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/moonbow_theme.dart';
import 'shell/app_shell.dart';
import 'state/app_state.dart';

class MoonbowApp extends ConsumerWidget {
  const MoonbowApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return MaterialApp(
      title: 'Moonbow',
      debugShowCheckedModeBanner: false,
      themeMode: mode,
      theme: buildMoonbowTheme(Brightness.light),
      darkTheme: buildMoonbowTheme(Brightness.dark),
      themeAnimationDuration: const Duration(milliseconds: 400),
      locale: const Locale('id', 'ID'),
      supportedLocales: const [Locale('id', 'ID'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const AppShell(),
    );
  }
}
