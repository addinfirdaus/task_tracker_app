class TaskModel {

  final int id;
  final int userId;
  final String title;
  final bool completed;

  TaskModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.completed,
  });

  factory TaskModel.fromJson(
      Map<String, dynamic> json) {

    return TaskModel(
      id: json["id"] ?? 0,
      userId: json["userId"] ?? 0,
      title: json["title"] ?? "",
      completed: json["completed"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {

    return {
      "id": id,
      "userId": userId,
      "title": title,
      "completed": completed,
    };
  }
}