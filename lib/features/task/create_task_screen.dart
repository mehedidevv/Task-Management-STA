import 'package:get/get.dart';
import 'package:flutter/material.dart';

class CreateTaskScreen extends StatelessWidget {
  CreateTaskScreen({super.key});

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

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
          FilledButton.icon(
            onPressed: () {
              print('Title: ${titleController.text}');
              print('Description: ${descriptionController.text}');
              Get.back();
              Get.snackbar('Created', 'Your task was created');
            },
            icon: const Icon(Icons.add_task),
            label: const Text('Create Task'),
          ),
        ],
      ),
    );
  }
}
