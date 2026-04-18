import 'package:clinic_system/features/auth/presentation/pages/login/login_page.dart';
import 'package:clinic_system/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:go_router/go_router.dart';

import 'routes.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: Routes.login,
    routes: [
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: Routes.dashboard,
        builder: (context, state) => const DashboardPage(),
      ),
    ],
  );
}