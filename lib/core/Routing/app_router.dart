import 'package:Orange_Express/core/Routing/routes.dart';
import 'package:flutter/material.dart';

import '../../feature/home/UI/home_screen.dart';
import '../../feature/login/UI/widgets/login_screen.dart';
import '../wedgits/splash_screen.dart';
import '../wedgits/no_connectivity_screen.dart';

class AppRouter {
  Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case Routes.noConnectivityScreen:
        return MaterialPageRoute(builder: (_) => const NoConnectivityScreen());
      case Routes.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.loginScreen:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                  body: Center(
                    child: Text('No route defined for ${settings.name}'),
                  ),
                ));
    }
  }
}
