import 'package:assignment_project/core/constants/colors.dart';
import 'package:assignment_project/core/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var isPasswordHidden = true.obs;
  var isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  Future<void> login(String username, String password) async {
    try {
      isLoading.value = true;
      if (username == 'user' && password == 'password') {
        isLoggedIn.value = true;
        await _saveLoginStatus(true);
        Get.snackbar(
          'Login Successful',
         'Welcome back, $username!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: D4MColors.success,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      } else {
        throw Exception('Invalid credentials');
      }
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    isLoggedIn.value = false;
    _saveLoginStatus(false);
  }

  Future<void> _saveLoginStatus(bool status) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', status);
    } catch (e) {
      Get.snackbar(
        'Saving Token Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: D4MColors.error,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 1));
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool('isLoggedIn') ?? false;
    if (isLoggedIn.value) {
      Get.offNamed(AppPages.home);
    } else {
      Get.offNamed(AppPages.login);
    }
  }
}
