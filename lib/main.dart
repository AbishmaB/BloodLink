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
import 'screens/citymanager/city_manager_dashboard.dart';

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
        '/city-manager': (context) => const CityManagerDashboard(),
        '/events': (context) =>
            const Scaffold(body: Center(child: Text('Events — Coming Next'))),
      },
    );
  }
}
