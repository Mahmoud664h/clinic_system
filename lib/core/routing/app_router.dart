import 'package:clinic_system/features/appointments/presentation/pages/appointments_page.dart';
import 'package:clinic_system/features/auth/presentation/pages/login/login_page.dart';
import 'package:clinic_system/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:clinic_system/features/doctors/presentation/pages/doctors_page.dart';
import 'package:clinic_system/features/patients/presentation/pages/patients_page.dart';
import 'package:clinic_system/features/settings/presentation/pages/settings_page.dart';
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
      GoRoute(
        path: Routes.appointments,
        builder: (context, state) => const AppointmentsPage(),
      ),
      GoRoute(
        path: Routes.doctors,
        builder: (context, state) => const DoctorsPage(),
      ),
      GoRoute(
        path: Routes.patients,
        builder: (context, state) => const PatientsPage(),
      ),
      GoRoute(
        path: Routes.settings,
        builder: (context, state) => const SettingsPage(),
      ),
    ],
  );
}
