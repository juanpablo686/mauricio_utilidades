// lib/models/todo_list.dart
// Modelo TodoList para gestionar las tareas

import 'task.dart';

class TodoList {
  final List<Task> _tasks = [];

  List<Task> get tasks => List.unmodifiable(_tasks);

  void add(Task task) => _tasks.add(task);

  bool complete(String title) {
    final idx = _tasks.indexWhere((e) => e.title == title);
    if (idx == -1) return false;
    _tasks[idx].completed = true;
    return true;
  }

  bool remove(String title) {
    final idx = _tasks.indexWhere((t) => t.title == title);
    if (idx == -1) return false;
    _tasks.removeAt(idx);
    return true;
  }

  List<Task> filter({bool? completed}) {
    if (completed == null) return List.unmodifiable(_tasks);
    return _tasks.where((t) => t.completed == completed).toList();
  }
}