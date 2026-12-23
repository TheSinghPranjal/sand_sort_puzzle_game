import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/settings/settings_repository.dart';
import '../l10n/l10n.dart';
import '../shared/ads/ads_service.dart';
import '../shared/ads/banner_ad_bar.dart';
import '../shared/audio/audio_service.dart';
import 'router.dart';
import 'theme.dart';

class SandSortApp extends ConsumerStatefulWidget {
  const SandSortApp({super.key});

  @override
  ConsumerState<SandSortApp> createState() => _SandSortAppState();
}

class _SandSortAppState extends ConsumerState<SandSortApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(ref.read(adsServiceProvider).initialize());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final audio = ref.read(audioServiceProvider);
    state == AppLifecycleState.resumed
        ? audio.onAppResumed()
        : audio.onAppPaused();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(musicSyncProvider);
    final language = ref.watch(settingsProvider.select((s) => s.language));
    final themeMode = ref.watch(settingsProvider.select((s) => s.themeMode));
    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      // The player's choice always wins over the device language; English is
      // the default until they pick another one in Settings.
      locale: language.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: themeMode,
      themeAnimationDuration: themeAnimationDuration,
      themeAnimationCurve: themeAnimationCurve,
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) =>
          AdsAppShell(child: child ?? const SizedBox.shrink()),
    );
  }
}
