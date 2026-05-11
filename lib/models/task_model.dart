class TaskModel {
  String id;
  String title;
  String description;
  String date;
  bool status;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.status,
  });
}