import 'package:flutter/material.dart';
import 'todo_page.dart'; // ← très important

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Accueil")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => TodosPage()),
            );
          },
          child: const Text("Voir Todos"),
        ),
      ),
    );
  }
}
