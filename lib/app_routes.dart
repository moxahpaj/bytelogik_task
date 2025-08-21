import 'package:bytelogik/features/onboarding/login_register_screen.dart';
import 'package:flutter/cupertino.dart';

import 'features/home/home_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String home = '/home';

  static String? previousScreen;
  static String? currentScreen;

  static Route<dynamic> onGenerateRoute(RouteSettings setting) {
    return CupertinoPageRoute(
      builder: (context) {
        previousScreen = currentScreen;
        currentScreen = setting.name;
        final args = setting.arguments;

        switch (setting.name) {
          case login:
            return const LoginOrRegisterScreen();
          case home:
            return HomeScreen(name: args as String);
          default:
            return const LoginOrRegisterScreen();
        }
      },
    );
  }
}
