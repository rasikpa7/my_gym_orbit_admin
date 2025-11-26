import 'package:flutter/material.dart';
import 'app_navigation.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/onboarding_page.dart';
import '../../features/members/presentation/pages/members_list_page.dart';
import '../../features/financial/presentation/pages/payments_page.dart';
import '../../features/reports/presentation/pages/analytics_page.dart';
import '../../features/trainers/presentation/pages/trainers_page.dart';
import '../../features/leads/presentation/pages/leads_page.dart';
import '../../features/equipment/presentation/pages/equipment_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String members = '/members';
  static const String payments = '/payments';
  static const String analytics = '/analytics';
  static const String trainers = '/trainers';
  static const String leads = '/leads';
  static const String equipment = '/equipment';
  static const String settings = '/settings';
  
  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingPage());
      
      case home:
        return MaterialPageRoute(builder: (_) => const AppNavigation());
      
      case members:
        return MaterialPageRoute(builder: (_) => const MembersListPage());
      
      case payments:
        return MaterialPageRoute(builder: (_) => const PaymentsPage());
      
      case analytics:
        return MaterialPageRoute(builder: (_) => const AnalyticsPage());
      
      case trainers:
        return MaterialPageRoute(builder: (_) => const TrainersPage());
      
      case leads:
        return MaterialPageRoute(builder: (_) => const LeadsPage());
      
      case equipment:
        return MaterialPageRoute(builder: (_) => const EquipmentPage());
      
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsPage());
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${routeSettings.name}'),
            ),
          ),
        );
    }
  }
}

