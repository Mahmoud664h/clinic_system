import 'package:clinic_system/core/widgets/responsive_layout.dart';
import 'package:clinic_system/features/patients/presentation/pages/desktop/desktop_patients_view.dart';
import 'package:clinic_system/features/patients/presentation/pages/mobile/mobile_patients_view.dart';
import 'package:flutter/material.dart';

class PatientsPage extends StatelessWidget {
  const PatientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: const MobilePatientsView(),
      desktop: const DesktopPatientsView(),
    );
  }
}
