import 'package:clinic_system/core/constants/app_sizes.dart';
import 'package:clinic_system/core/mixins/navigation_mixin.dart';
import 'package:clinic_system/features/dashboard/presentation/widgets/dashboard_content.dart';
import 'package:clinic_system/features/dashboard/presentation/widgets/sidebar.dart';
import 'package:flutter/material.dart';

class DesktopDashboardView extends StatefulWidget {
  const DesktopDashboardView({super.key});

  @override
  State<DesktopDashboardView> createState() => _DesktopDashboardViewState();
}

class _DesktopDashboardViewState extends State<DesktopDashboardView>
    with NavigationMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SizedBox(
            width: AppSizes.sidebarWidth,
            child: Sidebar(
              selectedItem: currentPage,
              onItemTap: onSidebarItemTap,
            ),
          ),
          const Expanded(child: DashboardContent()),
        ],
      ),
    );
  }
}
