import 'package:assignment_project/common/widgets/custom_loading_indicator.dart';
import 'package:assignment_project/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../authentication/presentation/controllers/auth_controller.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return  Scaffold(
      body:Center(
        child: CustomLoadingIndicator(
          strokeWidth: 3,
          size: 50,
          color: isDarkMode ? D4MColors.light: D4MColors.primary,
        ),
      ),
    );
  }
}
