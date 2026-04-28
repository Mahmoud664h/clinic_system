// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get login => 'Login';

  @override
  String get user => 'User';

  @override
  String get password => 'Password';

  @override
  String get welcome => 'Welcome Back!';

  @override
  String get loginBody => 'Login in to your account';

  @override
  String get userRequired => 'User is required';

  @override
  String get invalidCredentials => 'Invalid user Or Invalid Password';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get invalidPassword => 'Invalid Password';

  @override
  String get loginSuccess => 'Login successful';
}
