import 'package:flutter/material.dart';
import '../model/todo_model.dart';
import '../providers/todo_provider.dart';
import 'package:provider/provider.dart';

class EditScreen extends StatefulWidget {
  final Todo? todo;
  const EditScreen({super.key, this.todo});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController controller;

  @override
  void initState() {
    controller = TextEditingController(text: widget.todo?.task ?? "");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.read<TodoState>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.todo == null ? "Create Todo" : "Edit Todo"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              maxLines: 5,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Task",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final text = controller.text.trim();

                if (text.isEmpty) return;

                if (widget.todo == null) {
                  state.addTodo(text);
                } else {
                  state.editTodo(widget.todo!.id, text);
                }

                Navigator.pop(context);
              },
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}
