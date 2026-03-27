class Todo {
  final int id;
  final String title;
  final bool isCompleted;

  Todo({required this.id, required this.title, required this.isCompleted});

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      title: json['title'],
      // Ensure this matches the JSON key from NestJS
      isCompleted: json['isCompleted'] ?? false,
    );
  }
}
