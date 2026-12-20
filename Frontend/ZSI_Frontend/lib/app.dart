// lib/app.dart - ZSI Wildlife App Root Widget
// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';
import 'core/services/locale_service.dart';
import 'core/theme/app_theme.dart';
import 'l10n/l10n.dart';
import 'screens/index.dart';

class FishIDIndiaApp extends StatelessWidget {
  const FishIDIndiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale?>(
      valueListenable: LocaleService.locale,
      builder: (context, locale, _) => MaterialApp(
        title: 'WildID',
        theme: AppTheme.theme,
        debugShowCheckedModeBanner: false,
        darkTheme: AppTheme.darkTheme,
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const SplashScreen(),
      ),
    );
  }
}
