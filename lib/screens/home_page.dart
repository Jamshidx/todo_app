import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/widgets/todo_tile.dart';
import '../providers/todo_provider.dart';
import 'edit_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TodoState>();
    final isLight = Theme.of(context).brightness == Brightness.light;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo App"),
        actions: [
          IconButton(
            onPressed: () {
              context.read<ThemeState>().changeTheme();
            },
            icon: Icon(
              context.watch<ThemeState>().value
                  ? Icons.light_mode
                  : Icons.dark_mode,
              color: isLight ? Colors.orange.shade800 : Colors.white,
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: "All"),
            Tab(text: "Active"),
            Tab(text: "Completed"),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const EditScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [
          TodoTile(todos: state.todos, state: state),
          TodoTile(todos: state.activeTodos, state: state),
          TodoTile(todos: state.completedTodos, state: state),
        ],
      ),
    );
  }
}
