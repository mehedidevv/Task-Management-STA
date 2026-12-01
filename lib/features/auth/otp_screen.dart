import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../widgets/auth_header.dart';
import '../controller/verifyOtpController.dart';
import 'login_screen.dart';

class OtpScreen extends StatelessWidget {
  OtpScreen({super.key, required this.email});

  // Email comes from the Signup screen.
  final String email;

  final TextEditingController otpController = TextEditingController();
  final VerifyOtpController verifyOtpController =
      Get.put(VerifyOtpController());

  Future<void> verifyOtp() async {
    final bool isSuccess = await verifyOtpController.verifyOtp(
      email: email,
      otp: otpController.text,
    );

    if (isSuccess) {
      Get.snackbar('Success', 'Your account is verified');
      // Go to Login and remove Signup + OTP from the back stack.
      Get.offAll(() => LoginScreen());
    } else {
      Get.snackbar('Error', 'Invalid OTP');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // An empty AppBar gives us a back arrow to the Signup screen.
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          AuthHeader(
            icon: Icons.mark_email_read_outlined,
            title: 'Verify Email',
            subtitle: 'Enter the 6-digit code we sent to\n$email',
          ),
          const SizedBox(height: 32),
          TextField(
            controller: otpController,
            keyboardType: TextInputType.number,
            maxLength: 6,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 16,
            ),
            decoration: const InputDecoration(hintText: '000000', counterText: ''),
          ),
          const SizedBox(height: 32),
          Obx(
            () => FilledButton(
              onPressed: verifyOtpController.isLoading.value ? null : verifyOtp,
              child: verifyOtpController.isLoading.value
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Verify'),
            ),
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
