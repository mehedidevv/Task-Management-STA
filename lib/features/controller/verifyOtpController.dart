import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class VerifyOtpController extends GetxController {
  final String baseUrl = 'https://task-management-nu-wheat-23.vercel.app/api/v1';

  final RxBool isLoading = false.obs;

  Future<bool> verifyOtp({required String email, required String otp}) async {
    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/verify-otp'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'gmail': email,
          'otp': otp,
          'purpose': 'VERIFICATION',
        }),
      );

      print('Status Code: ${response.statusCode}');
      print('Response: ${response.body}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print('Verify OTP error: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
