import 'package:clinic_system/core/widgets/responsive_layout.dart';
import 'package:clinic_system/features/dashboard/presentation/pages/desktop/desktop_dashboard_view.dart';
import 'package:clinic_system/features/dashboard/presentation/pages/mobile/mobile_dashboard_view.dart';
import 'package:flutter/widgets.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      mobile: MobileDashboardView(),
      desktop: DesktopDashboardView(),
    );
  }
}
