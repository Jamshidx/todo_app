import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/l10n/app_localizations.dart';
import 'package:todo_app/providers/locale_provider.dart';
import 'package:todo_app/widgets/todo_tile.dart';
import '../providers/todo_provider.dart';
import 'edit_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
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
        title: Text(AppLocalizations.of(context)!.todoApp),
        leading: PopupMenuButton<Locale>(
          icon: Icon(Icons.language),
          onSelected: (Locale locale){
            context.read<LocaleProvider>().setLocale(locale);
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem(
              value: Locale('en'),
              child: Row(
                children: [
                  Text('🇬🇧'),
                  SizedBox(width: 8),
                  Text('English'),
                ],
              ),
            ),
            PopupMenuItem(
              value: Locale('ru'),
              child: Row(
                children: [
                  Text('🇷🇺'),
                  SizedBox(width: 8),
                  Text('Русский'),
                ],
              ),
            ),
            PopupMenuItem(
              value: Locale('uz'),
              child: Row(
                children: [
                  Text('🇺🇿'),
                  SizedBox(width: 8),
                  Text('O\'zbekcha'),
                ],
              ),
            ),
          ]
        ),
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
            Tab(text: AppLocalizations.of(context)!.all),
            Tab(text: AppLocalizations.of(context)!.active),
            Tab(text: AppLocalizations.of(context)!.completed),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: Colors.lightBlue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const EditScreen()),
          );
        },
        child: const Icon(Icons.add, color: Colors.white,),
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
