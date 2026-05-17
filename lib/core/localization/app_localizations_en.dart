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

  @override
  String get dashboard => 'Dashboard';

  @override
  String get dashboardSubtitle =>
      'Manage your clinic and monitor daily activities';

  @override
  String get totalPatients => 'Total Patients';

  @override
  String get todayAppointments => 'Today\'s Appointments';

  @override
  String get activeDoctors => 'Active Doctors';

  @override
  String get revenue => 'Revenue';

  @override
  String get confirmed => 'Confirmed';

  @override
  String get pending => 'Pending';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get appointments => 'Appointments';

  @override
  String get patients => 'Patients';

  @override
  String get doctors => 'Doctors';

  @override
  String get settings => 'Settings';

  @override
  String get logout => 'Logout';
}
