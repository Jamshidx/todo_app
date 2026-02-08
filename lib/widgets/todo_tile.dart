import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/screens/todo_details_page.dart';
import '../model/todo_model.dart';
import '../providers/todo_provider.dart';
import '../screens/edit_page.dart';

class TodoTile extends StatelessWidget {
  final List<Todo> todos;
  final TodoState state;

  const TodoTile({super.key, required this.todos, required this.state});

  @override
  Widget build(BuildContext context) {
    final state = context.read<TodoState>();

    return ReorderableListView.builder(
      onReorder: state.reorderTodo,
      itemCount: todos.length,
      itemBuilder: (BuildContext context, int index) {
        final todo = todos[index];
        return Dismissible(
          key: ValueKey(todo.id),
          direction: DismissDirection.horizontal,
          confirmDismiss: (direction) async {
            if (direction == DismissDirection.startToEnd) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => EditScreen(todo: todo)),
              );
              return false;
            } else {
              state.deleteTodo(todo.id);
              return true;
            }
          },
          background: Container(
            color: Colors.blue,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 20),
            child: const Icon(Icons.edit, color: Colors.white),
          ),
          secondaryBackground: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          child: ListTile(
            onTap: todo.task.length > 50 ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TodoDetailsScreen(todo: todo),
                ),
              );
            } : null,
            title: Text(
              todo.task,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                decoration: todo.isCompleted
                    ? TextDecoration.lineThrough
                    : null,
              ),
            ),
            leading: Checkbox(
              value: todo.isCompleted,
              onChanged: (_) => state.toggleTodo(todo.id),
            ),
          ),
        );
      },
    );
  }
}
