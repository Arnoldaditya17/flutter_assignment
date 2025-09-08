import 'package:assignment_project/features/dashboard/presentation/bindings/dashboard_binding.dart';
import 'package:assignment_project/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:assignment_project/features/splash/presentation/screen/splash_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import '../../features/authentication/presentation/bindings/auth_binding.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.splash;
  static const login = Routes.login;
  static const home = Routes.home;

  static final routes = [
    GetPage(
      name: _Paths.splash,
      page: () =>SplashScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.login,
      page: () => LoginScreen(),
    ),
    GetPage(
      name: _Paths.home,
      page: () => DashboardScreen(),
      binding: DashBoardBinding()
    ),
  ];
}
