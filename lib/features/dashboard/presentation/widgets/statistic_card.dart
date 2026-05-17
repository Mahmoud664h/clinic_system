import 'package:clinic_system/core/constants/app_sizes.dart';
import 'package:clinic_system/core/extensions/context_extensions.dart';
import 'package:clinic_system/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class StatisticCard extends StatelessWidget {
  const StatisticCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });
  final String title;
  final String value;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSizes.padding),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        boxShadow: const [
          BoxShadow(
            blurRadius: AppSizes.spacingSmall,
            offset: Offset(0, 2),
            color: Colors.black12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primaryColor, size: AppSizes.spacingXL),

          const SizedBox(height: AppSizes.spacingMedium),

          Text(value, style: context.textTheme.bodyMedium),

          const SizedBox(height: AppSizes.spacingMin),

          Text(title, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
