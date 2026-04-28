import 'package:clinic_system/core/localization/app_localizations.dart';

class Validators {
  static String? user({
    required AppLocalizations translateText,
    String? value,
  }) {
    if (value == null || value.trim().isEmpty) {
      return translateText.userRequired;
    }

    return null;
  }

  static String? password({
    required AppLocalizations translateText,
    String? value,
  }) {
    if (value == null || value.isEmpty) {
      return translateText.passwordRequired;
    }

    return null;
  }
}
