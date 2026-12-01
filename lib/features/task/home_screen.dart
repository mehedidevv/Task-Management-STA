import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../widgets/single_task_widget.dart';
import '../auth/login_screen.dart';
import 'create_task_screen.dart';
import 'edit_task_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Map<String, String>> tasks = [
    {
      'title': 'Learn Flutter widgets',
      'subtitle': 'Practice Row, Column, Container and ListView.',
    },
    {
      'title': 'Build the login screen',
      'subtitle': 'Email field, password field and a login button.',
    },
    {
      'title': 'Learn GetX navigation',
      'subtitle': 'Get.to, Get.back and Get.offAll.',
    },
    {
      'title': 'Connect a REST API',
      'subtitle': 'Replace the dummy tasks with real data later.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Get.offAll(() => LoginScreen()),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return SingleTaskWidget(
            title: task['title']!,
            subtitle: task['subtitle']!,
            onEdit: () => Get.to(
              () => EditTaskScreen(
                title: task['title']!,
                description: task['subtitle']!,
              ),
            ),
            onDelete: () =>
                Get.snackbar('Deleted', '"${task['title']}" was deleted'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.to(() => CreateTaskScreen()),
        icon: const Icon(Icons.add),
        label: const Text('New Task'),
      ),
    );
  }
}
