import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class SignInController extends GetxController {
  final String baseUrl = 'https://task-management-nu-wheat-23.vercel.app/api/v1';

  final RxBool isLoading = false.obs;

  Future<bool> signIn({required String email, required String password}) async {
    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/signin'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'gmail': email, 'password': password}),
      );

      print('Status Code: ${response.statusCode}');
      print('Response: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final String accessToken = data['data']['access_token'];

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', accessToken);
        print('Access token saved');

        // How to get the access token later (anywhere in the app):
        //
        // final prefs = await SharedPreferences.getInstance();
        // final String? token = prefs.getString('access_token');
        //
        // Use it in an API call header:
        // headers: {
        //   'Content-Type': 'application/json',
        //   'Authorization': 'Bearer $token',
        // },
        //
        // To remove it on logout:
        // await prefs.remove('access_token');1
        return true;
      }
      return false;
    } catch (e) {
      print('Sign in error: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
