import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../widgets/auth_header.dart';
import 'login_screen.dart';

class OtpScreen extends StatelessWidget {
  OtpScreen({super.key});

  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // An empty AppBar gives us a back arrow to the Signup screen.
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const AuthHeader(
            icon: Icons.mark_email_read_outlined,
            title: 'Verify Email',
            subtitle: 'Enter the 4-digit code we sent to\nyour email address',
          ),
          const SizedBox(height: 32),
          TextField(
            controller: otpController,
            keyboardType: TextInputType.number,
            maxLength: 4,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 24,
            ),
            decoration: const InputDecoration(hintText: '0000', counterText: ''),
          ),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: () {
              print('OTP: ${otpController.text}');
              Get.snackbar('Success', 'Your account is verified');
              // Go to Login and remove Signup + OTP from the back stack.
              Get.offAll(() => LoginScreen());
            },
            child: const Text('Verify'),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Didn't get the code?"),
              TextButton(
                onPressed: () =>
                    Get.snackbar('OTP', 'A new code has been sent'),
                child: const Text('Resend'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
