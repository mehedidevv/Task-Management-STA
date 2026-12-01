import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/task_model.dart';

class GetTaskController extends GetxController {
  final String baseUrl = 'https://task-management-nu-wheat-23.vercel.app/api/v1';

  final RxBool isLoading = false.obs;
  final RxList<TaskModel> tasks = <TaskModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    getTasks(); // load tasks when the controller is created
  }

  Future<void> getTasks() async {
    isLoading.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('access_token');

      final response = await http.get(
        Uri.parse('$baseUrl/tasks'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('Status Code: ${response.statusCode}');
      print('Response: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List taskList = data['data']['tasks'];

        tasks.value =
            taskList.map((json) => TaskModel.fromJson(json)).toList();
      }
    } catch (e) {
      print('Get tasks error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
