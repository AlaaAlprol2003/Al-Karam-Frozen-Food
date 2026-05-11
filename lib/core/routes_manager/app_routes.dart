import 'package:al_karam_freezables/features/auth/screens/login.dart';
import 'package:flutter/cupertino.dart';

class AppRoutes {
  static const String login = "login";

  static Route<dynamic>? appRouter(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        {
          return CupertinoPageRoute(builder: (context) => Login());
        }
    }
    return null;
  }
}
