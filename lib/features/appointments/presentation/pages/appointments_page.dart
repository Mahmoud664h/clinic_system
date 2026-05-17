import 'package:clinic_system/core/widgets/responsive_layout.dart';
import 'package:clinic_system/features/appointments/presentation/pages/desktop/desktop_appointments_view.dart';
import 'package:clinic_system/features/appointments/presentation/pages/mobile/mobile_appointments_view.dart';
import 'package:flutter/material.dart';

class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      mobile: MobileAppointmentsView(),
      desktop: DesktopAppointmentsView(),
    );
  }
}
