import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo.dart'; // Ensure this exists too!

class ApiService {
  // Use your computer's IP address (e.g., 192.168.1.15)
  // Do NOT use 'localhost' if testing on a physical phone.
  final String baseUrl = "http://localhost:3000/todos";

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  // READ (GET)
  Future<List<Todo>> getTodos() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: {'Authorization': 'Bearer ${await _getToken()}'},
      );
      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        return data.map((item) => Todo.fromJson(item)).toList();
      }
    } catch (e) {
      print("Error fetching: $e");
    }
    return [];
  }

  // CREATE (POST)
  Future<bool> createTodo(String title) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${await _getToken()}', // Don't forget this!
        },
        body: jsonEncode({'title': title}),
      );
      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      print("Create error: $e");
      return false;
    }
  }

  // UPDATE (PUT)
  Future<bool> updateTodo(int id, bool isCompleted) async {
    final response = await http.patch(
      // Use PATCH or PUT depending on your Controller
      Uri.parse("$baseUrl/$id"),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${await _getToken()}',
      },
      body: jsonEncode({'isCompleted': isCompleted}),
    );

    return response.statusCode == 200;
  }

  // DELETE (DEL)
  Future<void> deleteTodo(int id) async {
    await http.delete(
      Uri.parse('$baseUrl/$id'),
      headers: {'Authorization': 'Bearer ${await _getToken()}'},
    );
  }
}
