import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class SignUpController extends GetxController {
  final String baseUrl = 'https://task-management-nu-wheat-23.vercel.app/api/v1';

  final RxBool isLoading = false.obs;

  Future<bool> signUp({
    required String firstName,
    required String lastName,
    required String address,
    required String email,
    required String password,
  }) async {
    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/signup'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'first_name': firstName,
          'last_name': lastName,
          'address': address,
          'gmail': email,
          'password': password,
        }),
      );

      print('Status Code: ${response.statusCode}');
      print('Response: ${response.body}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print('Sign up error: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
