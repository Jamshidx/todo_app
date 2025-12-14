import 'package:flutter/material.dart';
import '../model/todo_model.dart';

class ThemeState extends ChangeNotifier {
  bool _value = true;

  void changeTheme() {
    _value = !_value;
    notifyListeners();
  }

  bool get value => _value;
}

class TodoState extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  List<Todo> get activeTodos => _todos.where((e) => !e.isCompleted).toList();

  List<Todo> get completedTodos => _todos.where((e) => e.isCompleted).toList();


  void addTodo(String task) {
    _todos.add(Todo(id: DateTime.now().millisecondsSinceEpoch, task: task));
    notifyListeners();
  }

  void toggleTodo(int id) {
    final todo = _todos.firstWhere((e) => e.id == id);
    todo.isCompleted = !todo.isCompleted;
    notifyListeners();
  }

  void editTodo(int id, String newTask) {
    final todo = _todos.firstWhere((e) => e.id == id);
    todo.task = newTask;
    notifyListeners();
  }

  void deleteTodo(int id) {
    _todos.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void reorderTodo(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final item = _todos.removeAt(oldIndex);
    _todos.insert(newIndex, item);
    notifyListeners();
  }

}
