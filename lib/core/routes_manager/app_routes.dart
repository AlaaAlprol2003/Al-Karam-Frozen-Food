import 'package:al_karam_freezables/features/auth/screens/login.dart';
import 'package:al_karam_freezables/features/auth/screens/register.dart';
import 'package:flutter/cupertino.dart';

class AppRoutes {
  static const String login = "login";
  static const String register = "register";

  static Route<dynamic>? appRouter(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        {
          return CupertinoPageRoute(builder: (context) => Login());
        }

        case AppRoutes.register:
        {
          return CupertinoPageRoute(builder: (context) => Register());
        }
    }
    return null;
  }
}
