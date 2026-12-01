/// One task from the API.
class TaskModel {
  TaskModel({
    required this.tId,
    required this.uuid,
    required this.title,
    required this.content,
    required this.status,
    required this.createAt,
    required this.updateAt,
  });

  final String tId;
  final String uuid;
  final String title;
  final String content;
  final String status;
  final String createAt;
  final String updateAt;

  /// Convert JSON (Map) into a TaskModel.
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      tId: json['TId'] ?? '',
      uuid: json['uuid'] ?? '',
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      status: json['status'] ?? '',
      createAt: json['create_at'] ?? '',
      updateAt: json['update_at'] ?? '',
    );
  }
}
