import 'package:clinic_system/core/extensions/context_extensions.dart';
import 'package:clinic_system/core/helpers/navigation_helper.dart';
import 'package:flutter/material.dart';

mixin NavigationMixin<T extends StatefulWidget> on State<T> {
  String? _currentPage;

  String get currentPage => _currentPage ?? context.tr.dashboard;

  void onSidebarItemTap(String item) {
    setState(() {
      _currentPage = item;
    });

    NavigationHelper.navigateFromSidebar(context, item);
  }
}
