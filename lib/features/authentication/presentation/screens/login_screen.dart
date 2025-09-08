import 'package:assignment_project/common/widgets/custom_loading_indicator.dart';
import 'package:assignment_project/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/constants/sizes.dart';
import '../../../../core/routes/app_pages.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final authController = Get.find<AuthController>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: D4MSizes.md),
          child: Column(
            children: [
              // Stack(alignment: Alignment.center, children: [
              //   ClipRRect(
              //     borderRadius: BorderRadius.circular(12),
              //     child: Image.asset('assets/images/map.jpeg',
              //         width: 380, height: 200, fit: BoxFit.cover),
              //   ),
              //   Lottie.asset('assets/lotties/4NGDhS5KoK.json',
              //       width: 120, height: 120),
              // ]),
              Lottie.asset('assets/lotties/4NGDhS5KoK.json',
                  width: 250, height: 250),
              const SizedBox(height: D4MSizes.spaceBtwSections),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/logos/splash_logo.png',
                      height: 35,
                      width: 35,
                      fit: BoxFit.fill,
                    ),
                  ),
                  const SizedBox(width: D4MSizes.sm),
                  Text(
                    "Drivers4me",
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: D4MSizes.spaceBtwItems),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Welcome Back! Please login to your account',
                  style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color,)
                ),
              ),
              const SizedBox(
                height: D4MSizes.spaceBtwItems,
              ),
              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  prefixIcon: const Icon(Icons.email),
                ),
              ),
              const SizedBox(
                height: D4MSizes.spaceBtwItems,
              ),
              Obx(
                () => TextField(
                  controller: passwordController,
                  obscureText: authController.isPasswordHidden.value,
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                        onPressed: () {
                          authController.togglePasswordVisibility();
                        },
                        icon: authController.isPasswordHidden.value
                            ? const Icon(Icons.visibility_off)
                            : const Icon(Icons.visibility)),
                    labelText: 'Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    prefixIcon: const Icon(Icons.lock),
                  ),
                ),
              ),
              const SizedBox(
                height: D4MSizes.spaceBtwItems * 2,
              ),
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      try {
                        await authController.login(
                          usernameController.text.trim(),
                          passwordController.text.trim(),
                        );
                        usernameController.clear();
                        passwordController.clear();

                        Get.offNamed(AppPages.home);
                      } catch (e) {

                        //isko ham seperate widget me daal ke bhi kar sakte hai
                        // like a global error snake bar jaise if we want to use it multiple places
                        Get.snackbar(
                          'Login Failed',
                          e.toString(),
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.redAccent,
                          colorText: Colors.white,
                          duration: const Duration(seconds: 3),
                        );
                      }
                    },
                    child: authController.isLoading.value
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CustomLoadingIndicator(
                              color: D4MColors.light,
                            ),
                          )
                        : const Text(
                            'Login',
                            style: TextStyle(fontSize: 18),
                          ),
                  ),
                ),
              ),

              const SizedBox(
                height: D4MSizes.spaceBtwItems,
              ),

              //For the better UX I have used TextButton instead of Row with Text and button
              // so that gestures are handled better
              TextButton(
                onPressed: () {},
                child: Text.rich(
                  TextSpan(
                    text: "Don't have an account? ",
                    style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                    ),
                    children: const [
                      TextSpan(
                        text: "Sign Up",
                        style: TextStyle(
                          color: D4MColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
