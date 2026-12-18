import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/providers.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/custom_font_loader.dart';
import 'package:al_ribat/app/shell/app_shell.dart';
import 'package:al_ribat/features/settings/presentation/widgets/app_lock_wrapper.dart';

class AlRibatApp extends ConsumerStatefulWidget {
  const AlRibatApp({super.key});

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  @override
  ConsumerState<AlRibatApp> createState() => _AlRibatAppState();
}

class _AlRibatAppState extends ConsumerState<AlRibatApp> {
  String? _checkedFontPath;
  AppFontFamily? _cachedFont;
  String? _cachedCustomPath;
  ThemeData? _cachedLight;
  ThemeData? _cachedDark;

  void _ensureCustomFont(AppSettings settings) {
    if (settings.fontFamily != AppFontFamily.custom) return;
    final path = settings.customFontPath;
    if (path == null || path == _checkedFontPath) return;
    _checkedFontPath = path;
    CustomFontLoader.ensureLoaded(path).then((ok) {
      if (!mounted || !ok) return;
      setState(() {
        _cachedLight = null;
        _cachedDark = null;
      });
    });
  }

  void _updateThemeCache(AppSettings settings) {
    final customReady = settings.fontFamily == AppFontFamily.custom &&
        CustomFontLoader.loadedPath == settings.customFontPath;
    final effectiveCustomPath = customReady ? settings.customFontPath : null;

    if (_cachedLight != null &&
        _cachedDark != null &&
        _cachedFont == settings.fontFamily &&
        _cachedCustomPath == effectiveCustomPath) {
      return;
    }

    _cachedFont = settings.fontFamily;
    _cachedCustomPath = effectiveCustomPath;
    _cachedLight = AppTheme.lightFor(
      fontFamily: settings.fontFamily,
      customFontPath: effectiveCustomPath,
    );
    _cachedDark = AppTheme.darkFor(
      fontFamily: settings.fontFamily,
      customFontPath: effectiveCustomPath,
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    _ensureCustomFont(settings);
    _updateThemeCache(settings);

    final mode = switch (settings.themeMode) {
      AppThemeMode.dark => ThemeMode.dark,
      AppThemeMode.light => ThemeMode.light,
      AppThemeMode.system => ThemeMode.system,
    };

    return MaterialApp(
      navigatorKey: AlRibatApp.navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'الرباط',
      // Future i18n hook: see docs/LOCALIZATION_GUIDE.md for ARB + Transcreation.
      locale: const Locale('ar'),
      theme: _cachedLight ?? AppTheme.lightTheme,
      darkTheme: _cachedDark ?? AppTheme.darkTheme,
      themeMode: mode,
      themeAnimationDuration: const Duration(milliseconds: 160),
      themeAnimationCurve: Curves.easeOutCubic,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        final scaled = mq.textScaler.scale(1.0) * settings.textScale.factor;
        return MediaQuery(
          data: mq.copyWith(
            textScaler: TextScaler.linear(scaled.clamp(0.80, 1.35)),
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: AppLockWrapper(
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        );
      },
      home: const WithForegroundTask(
        child: AppShell(),
      ),
    );
  }
}
