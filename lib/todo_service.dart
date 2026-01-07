import 'dart:convert';
import 'package:http/http.dart' as http;
import 'todo.dart';

class TodoService {
  Future<List<Todo>> fetchTodos() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/todos'),
    );

    if (response.statusCode == 200) {
      List jsonData = json.decode(response.body);
      return jsonData.map((e) => Todo.fromJson(e)).toList();
    } else {
      throw Exception("Erreur de chargement");
    }
  }
}
