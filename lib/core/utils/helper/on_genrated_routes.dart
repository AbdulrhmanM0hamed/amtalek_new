import 'package:flutter/material.dart';
import '../../../features/home/bottom_nav_bar/layout_screen.dart';
import '../../../features/profile/presentation/pages/profile_page.dart';
import '../../../features/profile/presentation/pages/edit_profile_page.dart';
import '../../../features/profile/presentation/pages/security_page.dart';
import '../../../features/auth/presentation/pages/login_page.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String security = '/security';
  static const String login = '/login';
}

class OnGeneratedRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => const LayoutScreen(),
          settings: settings,
        );

      case AppRoutes.profile:
        return MaterialPageRoute(
          builder: (_) => const ProfilePage(),
          settings: settings,
        );

      case AppRoutes.editProfile:
        final profile = settings.arguments;
        return MaterialPageRoute(
          builder: (_) => EditProfilePage(profile: profile),
          settings: settings,
        );

      case AppRoutes.security:
        return MaterialPageRoute(
          builder: (_) => const SecurityPage(),
          settings: settings,
        );

      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
          settings: settings,
        );

      default:
        return null;
    }
  }
}
