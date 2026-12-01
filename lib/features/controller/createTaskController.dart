import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CreateTaskController extends GetxController {
  final String baseUrl = 'https://task-management-nu-wheat-23.vercel.app/api/v1';

  final RxBool isLoading = false.obs;

  Future<bool> createTask({
    required String title,
    required String content,
    String status = 'pending',
  }) async {
    isLoading.value = true;

    try {
      // Get the saved access token (saved after login).
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('access_token');

      final response = await http.post(
        Uri.parse('$baseUrl/tasks'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'title': title,
          'content': content,
          'status': status,
        }),
      );

      print('Status Code: ${response.statusCode}');
      print('Response: ${response.body}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print('Create task error: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
