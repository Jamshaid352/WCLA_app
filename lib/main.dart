import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_localizations.dart';
import 'navigation/app_navigation_shell.dart';
import 'screens/app_splash_screen.dart';
import 'services/local_notification_service.dart';
import 'services/wcla_api_client.dart';
import 'state/app_preferences.dart';
import 'state/app_content_store.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(LocalNotificationService.instance.bootstrap());
  runApp(const WclaApp());
}

class WclaApp extends StatefulWidget {
  const WclaApp({super.key});

  @override
  State<WclaApp> createState() => _WclaAppState();
}

class _WclaAppState extends State<WclaApp> {
  late final AppPreferences _preferences;
  late final AppContentStore _contentStore;
  late final Future<void> _startup;

  @override
  void initState() {
    super.initState();
    _preferences = AppPreferences();
    _contentStore = AppContentStore(apiClient: WclaApiClient());
    unawaited(_contentStore.refresh());
    _startup = _initialize();
  }

  Future<void> _initialize() async {
    await Future.wait<void>([
      _preferences.initialize(),
      Future<void>.delayed(const Duration(milliseconds: 700)),
    ]);
  }

  @override
  void dispose() {
    _preferences.dispose();
    _contentStore.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _preferences,
      builder:
          (context, _) => MaterialApp(
            title: 'WCLA',
            debugShowCheckedModeBanner: false,
            locale: _preferences.locale,
            supportedLocales: const [Locale('en'), Locale('ur')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: AppTheme.light,
            home: AppContentScope(
              store: _contentStore,
              child: AppPreferencesScope(
                preferences: _preferences,
                child: FutureBuilder<void>(
                  future: _startup,
                  builder: (context, snapshot) {
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 320),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, animation) {
                        final position = Tween<Offset>(
                          begin: const Offset(0, .015),
                          end: Offset.zero,
                        ).animate(animation);
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: position,
                            child: child,
                          ),
                        );
                      },
                      child:
                          snapshot.connectionState != ConnectionState.done
                              ? const AppSplashScreen(
                                key: ValueKey('app-splash'),
                              )
                              : const AppNavigationShell(
                                key: ValueKey('app-navigation-shell'),
                              ),
                    );
                  },
                ),
              ),
            ),
          ),
    );
  }
}
