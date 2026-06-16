import 'package:al_karam_freezables/features/auth/screens/login.dart';
import 'package:al_karam_freezables/features/auth/screens/register.dart';
import 'package:al_karam_freezables/features/main_layout/cubit/main_layout_cubit.dart';
import 'package:al_karam_freezables/features/main_layout/main_layout_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  static const String login = "login";
  static const String register = "register";
  static const String mainLayout = "maqin_layout";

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

      case AppRoutes.mainLayout:
        {
          return CupertinoPageRoute(
            builder: (context) => BlocProvider<MainLayoutCubit>(
              create: (context) => MainLayoutCubit(),
              child: MainLayoutScreen(),
            ),
          );
        }
    }
    return null;
  }
}
