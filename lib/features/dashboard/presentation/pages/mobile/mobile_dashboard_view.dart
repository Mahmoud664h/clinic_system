import 'package:clinic_system/core/mixins/navigation_mixin.dart';
import 'package:clinic_system/features/dashboard/presentation/widgets/dashboard_content.dart';
import 'package:clinic_system/features/dashboard/presentation/widgets/dashboard_drawer.dart';
import 'package:flutter/material.dart';

class MobileDashboardView extends StatefulWidget {
  const MobileDashboardView({super.key});

  @override
  State<MobileDashboardView> createState() => _MobileDashboardViewState();
}

class _MobileDashboardViewState extends State<MobileDashboardView>
    with NavigationMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DashboardDrawer(
        selectedItem: currentPage,
        onItemTap: onSidebarItemTap,
      ),
      appBar: AppBar(title: Text(currentPage)),
      body: const DashboardContent(),
    );
  }
}
