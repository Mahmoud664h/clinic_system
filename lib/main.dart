import 'package:clinic_system/core/localization/app_localizations.dart';
import 'package:clinic_system/core/routing/app_router.dart';
import 'package:clinic_system/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
    

  @override
  Widget build(BuildContext context) {
    String appLanguage = 'en';
    return MaterialApp.router(
       debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,
      locale:Locale(appLanguage),
       localizationsDelegates:AppLocalizations.localizationsDelegates,
      supportedLocales:  AppLocalizations.supportedLocales,
      routerConfig: AppRouter.router,
    );
  }
}
