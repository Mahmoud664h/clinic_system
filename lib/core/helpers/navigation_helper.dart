import 'package:clinic_system/core/extensions/context_extensions.dart';
import 'package:clinic_system/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationHelper {
  NavigationHelper._();

  static void navigateFromSidebar(BuildContext context, String item) {
    if (item == context.tr.logout) {
      context.go(Routes.login);
    } else if (item == context.tr.dashboard) {
      context.go(Routes.dashboard);
    } else if (item == context.tr.patients) {
      context.go(Routes.patients);
    } else if (item == context.tr.appointments) {
      context.go(Routes.appointments);
    } else if (item == context.tr.doctors) {
      context.go(Routes.doctors);
    } else if (item == context.tr.settings) {
      context.go(Routes.settings);
    }
  }
}
