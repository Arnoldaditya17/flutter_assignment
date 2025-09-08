import 'package:assignment_project/core/constants/colors.dart';
import 'package:assignment_project/core/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../authentication/presentation/controllers/auth_controller.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          TextButton(
            onPressed: () {
              authController.logout();
              Get.offAllNamed(AppPages.login);
            },
            child: const Text(
              'Logout',
              style: TextStyle(
                  color: D4MColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
      body: const Center(
        child: Text('Dashboard Screen'),
      ),
    );
  }
}
