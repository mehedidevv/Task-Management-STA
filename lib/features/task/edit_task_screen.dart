import 'package:get/get.dart';
import 'package:flutter/material.dart';

class EditTaskScreen extends StatelessWidget {
  EditTaskScreen({
    super.key,
    required String title,
    required String description,
  })  : titleController = TextEditingController(text: title),
        descriptionController = TextEditingController(text: description);

  final TextEditingController titleController;
  final TextEditingController descriptionController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Task')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Update your task',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: 'Title',
              prefixIcon: Icon(Icons.title),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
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
              Get.back(); // go back to Home
              Get.snackbar('Updated', 'Your task was updated');
            },
            icon: const Icon(Icons.save_outlined),
            label: const Text('Update Task'),
          ),
        ],
      ),
    );
  }
}
