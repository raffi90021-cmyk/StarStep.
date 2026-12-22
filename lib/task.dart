class Task {
  String title;
  DateTime scheduledAt;
  bool isCompleted;
  bool isMainTask;

  Task({
    required this.title,
    required this.scheduledAt,
    this.isCompleted = false,
    this.isMainTask = false,
  });
}