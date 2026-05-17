// features/dashboard/presentation/widgets/dashboard_drawer.dart

import 'package:clinic_system/core/constants/app_sizes.dart';
import 'package:clinic_system/features/dashboard/presentation/widgets/sidebar.dart';
import 'package:flutter/material.dart';

class DashboardDrawer extends StatelessWidget {
  const DashboardDrawer({
    super.key,
    required this.selectedItem,
    required this.onItemTap,
  });

  final String selectedItem;
  final ValueChanged<String> onItemTap;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: SizedBox(
          width: AppSizes.sidebarWidth,
          child: Sidebar(
            selectedItem: selectedItem,
            onItemTap: (item) {
              Navigator.pop(context); // إغلاق الـ Drawer
              onItemTap(item);
            },
          ),
        ),
      ),
    );
  }
}
