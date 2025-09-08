part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const login = _Paths.login;
  static const home = _Paths.home;
  static const splash = _Paths.splash;
}

abstract class _Paths {
  _Paths._();

  static const splash = '/splash_screen';
  static const login = '/login_screen';
  static const home = '/dashboard_screen';
}
