import 'package:clinic_system/core/constants/app_sizes.dart';
import 'package:clinic_system/core/extensions/context_extensions.dart';
import 'package:clinic_system/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppointmentCard extends StatelessWidget {
  const AppointmentCard({
    super.key,
    required this.patientName,
    required this.time,
    required this.doctorName,
    required this.status,
  });
  final String patientName;
  final String time;
  final String doctorName;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.padding),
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
          //patientName
          Text(patientName, style: context.textTheme.titleMedium),

          const SizedBox(height: AppSizes.spacingSmall),
          //time
          Text(time, style: context.textTheme.bodyMedium),

          const SizedBox(height: AppSizes.spacingSmall),
          //doctorName
          Text(doctorName, style: context.textTheme.bodyMedium),

          const SizedBox(height: AppSizes.spacingSmall),
          //status
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.spacingMedium,
              vertical: AppSizes.spacingMin,
            ),
            decoration: BoxDecoration(
              color: _getStatusColor(status).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppSizes.spacingMedium),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: _getStatusColor(status),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Confirmed':
        return AppColors.greenColor;
      case 'Cancelled':
        return AppColors.redColor;
      default:
        return AppColors.greyColor;
    }
  }
}
