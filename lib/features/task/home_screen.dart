import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../widgets/single_task_widget.dart';
import '../auth/login_screen.dart';
import '../controller/getTaskController.dart';
import 'create_task_screen.dart';
import 'edit_task_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final GetTaskController getTaskController = Get.put(GetTaskController());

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
      body: Obx(() {
        if (getTaskController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (getTaskController.tasks.isEmpty) {
          return const Center(child: Text('No tasks yet'));
        }

        return RefreshIndicator(
          onRefresh: getTaskController.getTasks,
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            itemCount: getTaskController.tasks.length,
            itemBuilder: (context, index) {
              final task = getTaskController.tasks[index];
              return SingleTaskWidget(
                title: task.title,
                subtitle: task.content,
                onEdit: () => Get.to(
                  () => EditTaskScreen(
                    title: task.title,
                    description: task.content,
                  ),
                ),
                onDelete: () =>
                    Get.snackbar('Deleted', '"${task.title}" was deleted'),
              );
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Get.to(() => CreateTaskScreen());
          // Reload the list after coming back from Create screen.
          getTaskController.getTasks();
        },
        icon: const Icon(Icons.add),
        label: const Text('New Task'),
      ),
    );
  }
}
