import 'package:assignment_project/core/routes/app_pages.dart';
import 'package:assignment_project/features/authentication/presentation/bindings/auth_binding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/theme/theme.dart';

class MyApp extends StatelessWidget {
 const MyApp({super.key});
  @override
  Widget build(BuildContext context) {

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: AuthBinding(),
      title: 'assignment app',
      themeMode: ThemeMode.light,
      theme: D4MAppTheme.lightTheme,
      darkTheme: D4MAppTheme.darkTheme,
      initialRoute:  AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
