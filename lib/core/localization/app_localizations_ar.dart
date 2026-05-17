// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get user => 'اسم المستخدم';

  @override
  String get password => 'كلمة المرور';

  @override
  String get welcome => 'مرحبًا بعودتك!';

  @override
  String get loginBody => 'قم بتسجيل الدخول إلى حسابك';

  @override
  String get userRequired => 'اسم المستخدم مطلوب';

  @override
  String get invalidCredentials =>
      'اسم المستخدم غير صحيح او كلمة المرور غير صحيح';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get invalidPassword => 'كلمة المرور غير صحيح';

  @override
  String get loginSuccess => 'تم تسجيل الدخول بنجاح';

  @override
  String get dashboard => 'لوحة التحكم';

  @override
  String get dashboardSubtitle => 'إدارة العيادة ومتابعة الأنشطة اليومية';

  @override
  String get totalPatients => 'إجمالي المرضى';

  @override
  String get todayAppointments => 'مواعيد اليوم';

  @override
  String get activeDoctors => 'الأطباء النشطون';

  @override
  String get revenue => 'الإيرادات';

  @override
  String get confirmed => 'مؤكد';

  @override
  String get pending => 'قيد الانتظار';

  @override
  String get cancelled => 'تم الإلغاء';

  @override
  String get appointments => 'المواعيد';

  @override
  String get patients => 'مرضى';

  @override
  String get doctors => 'الأطباء';

  @override
  String get settings => 'إعدادات';

  @override
  String get logout => 'تسجيل خروج';
}
