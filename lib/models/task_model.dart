/// A simple task. Only used to show dummy data in the UI.
class Task {
  const Task({required this.title, required this.description});

  final String title;
  final String description;
}

/// Fake tasks so the Home screen has something to show.
const List<Task> dummyTasks = [
  Task(
    title: 'Learn Flutter widgets',
    description: 'Practice Row, Column, Container and ListView.',
  ),
  Task(
    title: 'Build the login screen',
    description: 'Email field, password field and a login button.',
  ),
  Task(
    title: 'Learn GetX navigation',
    description: 'Get.to, Get.back and Get.offAll.',
  ),
  Task(
    title: 'Connect a REST API',
    description: 'Replace the dummy tasks with real data later.',
  ),
];
