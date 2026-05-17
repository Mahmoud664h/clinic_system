import 'package:clinic_system/core/constants/app_sizes.dart';
import 'package:clinic_system/features/dashboard/presentation/widgets/appointments_section.dart';
import 'package:clinic_system/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:clinic_system/features/dashboard/presentation/widgets/statistics_cards_section.dart';
import 'package:flutter/material.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DashboardHeader(),

          SizedBox(height: AppSizes.spacingLarge),

          // Statistics cards section
          StatisticsCardsSection(),

          SizedBox(height: AppSizes.spacingLarge),

          // Appointments section
          AppointmentsSection(),
        ],
      ),
    );
  }
}
