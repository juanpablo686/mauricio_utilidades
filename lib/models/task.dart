// lib/models/task.dart
// Modelo Task para el sistema de tareas

class Task {
  String title;
  String description;
  bool completed;

  Task(this.title, {this.description = '', this.completed = false});

  @override
  String toString() => 'Task(title: $title, completed: $completed)';
}