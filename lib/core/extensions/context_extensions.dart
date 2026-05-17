import 'package:clinic_system/core/localization/app_localizations.dart';
import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  AppLocalizations get tr => AppLocalizations.of(this)!;
  TextTheme get textTheme => Theme.of(this).textTheme;
}
