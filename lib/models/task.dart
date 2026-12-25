class Task {
  String name;
  bool isDone;
  double progress;
  String category;
  String priority;
  DateTime? dueDate;

  Task({
    required this.name,
    this.isDone = false,
    this.progress = 0.0,
    required this.category,
    this.priority = 'Medium',
    this.dueDate,
  });
}