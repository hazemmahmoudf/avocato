import 'package:el_avocato/core/routes/app_route.dart';
import 'package:el_avocato/features/auth/presentation/ui/screens/login_screens.dart';
import 'package:flutter/material.dart';
import 'package:el_avocato/features/splash/splash_screen.dart';

import '../../features/auth/presentation/ui/screens/register_screen.dart';

class Routed {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoute.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoute.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
 case AppRoute.login:
        return MaterialPageRoute(builder: (_) => const LoginScreens());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
