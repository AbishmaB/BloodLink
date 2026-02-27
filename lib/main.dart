import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'screens/shared/splash_screen.dart';
import 'screens/shared/login_screen.dart';
import 'screens/admin/admin_dashboard.dart';
import 'screens/admin/donor_database_screen.dart';
import 'screens/admin/reports_screen.dart';
import 'screens/hr/hr_dashboard.dart';
import 'screens/helpline/helpline_dashboard.dart';
import 'screens/volunteer/volunteer_dashboard.dart';
import 'screens/events/events_screen.dart';
import 'screens/city_manager/city_manager_dashboard.dart';
import 'screens/emergency/emergency_screen.dart';

void main() {
  runApp(const BloodLinkApp());
}

class BloodLinkApp extends StatelessWidget {
  const BloodLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BloodLink',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/admin': (context) => const AdminDashboard(),
        '/donors': (context) => const DonorDatabaseScreen(),
        '/reports': (context) => const ReportsScreen(),
        '/hr': (context) => const HRDashboard(),
        '/helpline': (context) => const HelplineDashboard(),
        '/volunteer': (context) => const VolunteerDashboard(),
        '/events': (context) => const EventsScreen(),
        '/city-manager': (context) => const CityManagerDashboard(),
        '/emergency': (context) => const EmergencyScreen(),
      },
    );
  }
}
