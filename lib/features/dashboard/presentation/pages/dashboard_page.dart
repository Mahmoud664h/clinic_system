import 'package:clinic_system/core/utils/responsive.dart';
import 'package:clinic_system/features/auth/presentation/pages/login/desktop/desktop_login_view.dart';
import 'package:clinic_system/features/auth/presentation/pages/login/mobile/mobile_login_view.dart';
import 'package:flutter/widgets.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (Responsive.isDesktop(context)) {
      return const DesktopLoginView();
    } else {
      return const MobileLoginView();
    }
  }
}