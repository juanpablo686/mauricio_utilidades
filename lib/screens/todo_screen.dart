// lib/screens/todo_screen.dart
// Pantalla para gestionar tareas

import 'package:flutter/material.dart';
import '../models/task.dart';
import '../models/todo_list.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({Key? key}) : super(key: key);

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final _todoList = TodoList();
  final _taskController = TextEditingController();
  String _filter = 'all'; // 'all', 'completed', 'pending'

  void _addTask() {
    if (_taskController.text.trim().isEmpty) return;
    
    setState(() {
      _todoList.add(Task(_taskController.text.trim()));
      _taskController.clear();
    });
  }

  void _toggleTask(String title) {
    setState(() {
      _todoList.complete(title);
    });
  }

  void _removeTask(String title) {
    setState(() {
      _todoList.remove(title);
    });
  }

  List<Task> _getFilteredTasks() {
    switch (_filter) {
      case 'completed':
        return _todoList.filter(completed: true);
      case 'pending':
        return _todoList.filter(completed: false);
      default:
        return _todoList.tasks;
    }
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredTasks = _getFilteredTasks();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tareas'),
        backgroundColor: Colors.purple.shade600,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: const InputDecoration(
                      labelText: 'Nueva tarea',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.add_task),
                    ),
                    onSubmitted: (value) => _addTask(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple.shade600,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Agregar'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                const Text('Filtrar: ', style: TextStyle(fontWeight: FontWeight.bold)),
                _buildFilterChip('Todas', 'all'),
                _buildFilterChip('Completadas', 'completed'),
                _buildFilterChip('Pendientes', 'pending'),
              ],
            ),
          ),
          Expanded(
            child: filteredTasks.isEmpty
                ? const Center(
                    child: Text(
                      'No hay tareas',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = filteredTasks[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        child: ListTile(
                          leading: Checkbox(
                            value: task.completed,
                            onChanged: task.completed ? null : (value) => _toggleTask(task.title),
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              decoration: task.completed ? TextDecoration.lineThrough : null,
                              color: task.completed ? Colors.grey : null,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _removeTask(task.title),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: _filter == value,
        onSelected: (selected) {
          setState(() {
            _filter = value;
          });
        },
        selectedColor: Colors.purple.shade100,
      ),
    );
  }
}