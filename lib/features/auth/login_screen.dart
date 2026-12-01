import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../widgets/auth_header.dart';
import '../task/home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final RxBool isLoading = false.obs;

  Future<void> login() async {
    isLoading.value = true;
    print('Email: ${emailController.text}');
    print('Password: ${passwordController.text}');
    // TODO: call the login API here. Fake delay for now.
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;
    Get.offAll(() => HomeScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 48),
            const AuthHeader(
              icon: Icons.lock_open_rounded,
              title: 'Welcome Back',
              subtitle: 'Log in to see your tasks',
            ),
            const SizedBox(height: 32),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Get.snackbar('Info', 'Coming soon'),
                child: const Text('Forgot Password?'),
              ),
            ),
            const SizedBox(height: 16),
            Obx(
              () => FilledButton(
                onPressed: isLoading.value ? null : login,
                child: isLoading.value
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Log In'),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account?"),
                TextButton(
                  onPressed: () => Get.off(() => SignupScreen()),
                  child: const Text('Sign Up'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
