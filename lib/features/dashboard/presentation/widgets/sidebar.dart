import 'package:clinic_system/core/constants/app_sizes.dart';
import 'package:clinic_system/core/extensions/context_extensions.dart';
import 'package:clinic_system/core/routing/routes.dart';
import 'package:clinic_system/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({
    super.key,
    required this.selectedItem,
    required this.onItemTap,
  });
  final String selectedItem;
  final ValueChanged<String> onItemTap;
  @override
  Widget build(BuildContext context) {
    final menuItems = [
      (icon: Icons.dashboard_outlined, title: context.tr.dashboard),
      (icon: Icons.people_outline, title: context.tr.patients),
      (icon: Icons.calendar_month_outlined, title: context.tr.appointments),
      (icon: Icons.medical_services_outlined, title: context.tr.doctors),
      (icon: Icons.settings_outlined, title: context.tr.settings),
    ];
    return Container(
      color: AppColors.primaryColor,
      padding: const EdgeInsets.all(AppSizes.padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Clinic System',
            style: context.textTheme.headlineSmall?.copyWith(
              color: AppColors.whiteColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSizes.spacingXL),
          ...menuItems.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: AppSizes.spacingMedium),
              child: Material(
                color: selectedItem == item.title
                    ? AppColors.whiteColor.withValues(alpha: 0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(AppSizes.radius),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppSizes.radius),
                  splashColor: AppColors.whiteColor.withValues(alpha: 0.15),
                  highlightColor: AppColors.whiteColor.withValues(alpha: 0.08),
                  hoverColor: AppColors.whiteColor.withValues(alpha: 0.05),
                  onTap: () => onItemTap(item.title),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.spacingMedium,
                    ),
                    leading: Icon(item.icon, color: AppColors.whiteColor),
                    title: Text(
                      item.title,
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: AppColors.whiteColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Spacer(),

          Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(AppSizes.radius),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppSizes.radius),
              splashColor: AppColors.whiteColor.withValues(alpha: 0.15),
              highlightColor: AppColors.whiteColor.withValues(alpha: 0.08),
              hoverColor: AppColors.whiteColor.withValues(alpha: 0.05),
              onTap: () {
                // Handle logout action
                context.go(Routes.login);
              },
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.spacingMedium,
                ),
                leading: const Icon(Icons.logout, color: AppColors.whiteColor),
                title: Text(
                  context.tr.logout,
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: AppColors.whiteColor,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
