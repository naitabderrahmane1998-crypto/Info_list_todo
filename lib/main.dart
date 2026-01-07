import 'package:flutter/material.dart';
import 'todo_page.dart'; // Page qui affiche les données JSON

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JSON Todos App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: TodosPage(), // On commence directement par la page Todos
    );
  }
}
