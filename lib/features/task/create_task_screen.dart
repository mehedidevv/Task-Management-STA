import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../controller/createTaskController.dart';

class CreateTaskScreen extends StatelessWidget {
  CreateTaskScreen({super.key});

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final CreateTaskController createTaskController =
      Get.put(CreateTaskController());

  Future<void> createTask() async {
    final bool isSuccess = await createTaskController.createTask(
      title: titleController.text,
      content: descriptionController.text,
    );

    if (isSuccess) {
      Get.back();
      Get.snackbar('Created', 'Your task was created');
    } else {
      Get.snackbar('Error', 'Task create failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Task')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'What do you need to do?',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: 'Title',
              prefixIcon: Icon(Icons.title),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: descriptionController,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'Description',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 32),
          Obx(
            () => FilledButton.icon(
              onPressed:
                  createTaskController.isLoading.value ? null : createTask,
              icon: const Icon(Icons.add_task),
              label: createTaskController.isLoading.value
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Create Task'),
            ),
          ),
        ],
      ),
    );
  }
}
