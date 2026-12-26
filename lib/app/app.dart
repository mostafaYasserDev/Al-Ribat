import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/providers.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/custom_font_loader.dart';
import 'package:al_ribat/app/shell/app_shell.dart';
import 'package:al_ribat/features/onboarding/presentation/onboarding_screen.dart';
import 'package:al_ribat/features/settings/presentation/widgets/app_lock_wrapper.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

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
  String? _cachedLocaleCode;
  ThemeData? _cachedLight;
  ThemeData? _cachedDark;
  late bool _showOnboarding;

  @override
  void initState() {
    super.initState();
    _showOnboarding = OnboardingStorage.shouldShow();
  }

  static Locale _resolveDeviceLocale(
    List<Locale>? deviceLocales,
    Iterable<Locale> supportedLocales,
  ) {
    if (deviceLocales != null) {
      for (final device in deviceLocales) {
        for (final supported in supportedLocales) {
          if (supported.languageCode == device.languageCode) {
            ActiveL10n.setLocaleCode(supported.languageCode);
            return supported;
          }
        }
      }
    }
    ActiveL10n.setLocaleCode('en');
    return const Locale('en');
  }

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

    final localeCode = settings.language.localeCode;
    if (_cachedLight != null &&
        _cachedDark != null &&
        _cachedFont == settings.fontFamily &&
        _cachedCustomPath == effectiveCustomPath &&
        _cachedLocaleCode == localeCode) {
      return;
    }

    _cachedFont = settings.fontFamily;
    _cachedCustomPath = effectiveCustomPath;
    _cachedLocaleCode = localeCode;
    _cachedLight = AppTheme.lightFor(
      fontFamily: settings.fontFamily,
      customFontPath: effectiveCustomPath,
      localeCode: localeCode,
    );
    _cachedDark = AppTheme.darkFor(
      fontFamily: settings.fontFamily,
      customFontPath: effectiveCustomPath,
      localeCode: localeCode,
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

    final selectedLocale = settings.language.localeCode != null
        ? Locale(settings.language.localeCode!)
        : null;
    if (selectedLocale != null) {
      ActiveL10n.setLocaleCode(selectedLocale.languageCode);
    }

    return MaterialApp(
      navigatorKey: AlRibatApp.navigatorKey,
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (ctx) => AppLocalizations.of(ctx).appTitle,
      locale: selectedLocale,
      localeListResolutionCallback: _resolveDeviceLocale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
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
          child: AppLockWrapper(
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
      home: _showOnboarding
          ? OnboardingScreen(
              onComplete: () => setState(() => _showOnboarding = false),
            )
          : const WithForegroundTask(
              child: AppShell(),
            ),
    );
  }
}
