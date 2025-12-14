import 'package:flutter/material.dart';
import '../model/todo_model.dart';

class TodoDetailsScreen extends StatelessWidget {
  final Todo todo;

  const TodoDetailsScreen({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          todo.task,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
