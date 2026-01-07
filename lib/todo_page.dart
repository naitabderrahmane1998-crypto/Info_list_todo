import 'package:flutter/material.dart';
import 'todo_service.dart';
import 'todo.dart';

class TodosPage extends StatelessWidget {
  TodosPage({super.key});

  final TodoService service = TodoService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todos")),
      body: FutureBuilder<List<Todo>>(
        future: service.fetchTodos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Erreur de chargement"));
          }

          final todos = snapshot.data!;

          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];
             return ListTile(
  title: Text(todo.title),
);

            },
          );
        },
      ),
    );
  }
}
