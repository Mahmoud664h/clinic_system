import 'package:clinic_system/core/constants/app_sizes.dart';
import 'package:clinic_system/core/extensions/context_extensions.dart';
import 'package:clinic_system/features/dashboard/presentation/widgets/statistic_card.dart';
import 'package:flutter/material.dart';

class StatisticsCardsSection extends StatelessWidget {
  const StatisticsCardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = [
      StatisticCard(
        title: context.tr.totalPatients,
        value: '1,250',
        icon: Icons.people_outline,
      ),
      StatisticCard(
        title: context.tr.todayAppointments,
        value: '48',
        icon: Icons.calendar_today_outlined,
      ),
      StatisticCard(
        title: context.tr.activeDoctors,
        value: '12',
        icon: Icons.medical_services_outlined,
      ),
      StatisticCard(
        title: context.tr.revenue,
        value: '\$8,450',
        icon: Icons.attach_money,
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        // عدد الأعمدة حسب العرض
        int crossAxisCount = 1;

        if (constraints.maxWidth >= 1200) {
          crossAxisCount = 4;
        } else if (constraints.maxWidth >= 900) {
          crossAxisCount = 2;
        } else if (constraints.maxWidth >= 600) {
          crossAxisCount = 2;
        }
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cards.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: AppSizes.spacingMedium,
            mainAxisSpacing: AppSizes.spacingMedium,
            childAspectRatio: 1.8,
          ),
          itemBuilder: (context, index) => cards[index],
        );
      },
    );
  }
}
