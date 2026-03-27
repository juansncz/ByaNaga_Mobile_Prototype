import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo.dart'; // IMPORTANT: Ensure this import exists

class AuthService {
  // Base URL for Auth and Todos (Adjust IP as needed)
  final String authUrl = "http://192.168.1.XX:3000/auth";
  final String todoUrl = "http://192.168.1.XX:3000/todos";

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  // --- AUTHENTICATION METHODS ---

  Future<Map<String, dynamic>> register(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$authUrl/register'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {"message": "Connection failed"};
    }
  }

  Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    // Decoy Bypass
    if (email == "user" && password == "1234") {
      const String mockJwt =
          "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbWFpbCI6ImFkbWluQHRlc3QuY29tIn0.fake_signature";
      await prefs.setString('token', mockJwt);
      return true;
    }

    try {
      final response = await http.post(
        Uri.parse('$authUrl/login'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        await prefs.setString('token', data['access_token']);
        return true;
      }
    } catch (e) {
      debugPrint("API Error: $e");
    }
    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  // --- CRUD METHODS (TODO OPERATIONS) ---

  // GET: Read (READ)
  Future<List<Todo>> getTodos() async {
    final token = await _getToken();
    final response = await http.get(
      Uri.parse(todoUrl),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((item) => Todo.fromJson(item)).toList();
    }
    return [];
  }

  // POST: Create (CREATE)
  Future<void> createTodo(String title) async {
    final token = await _getToken();
    await http.post(
      Uri.parse(todoUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'title': title}),
    );
  }

  // PUT: Update (UPDATE)
  Future<void> updateTodo(int id, bool status) async {
    final token = await _getToken();
    await http.put(
      Uri.parse('$todoUrl/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'isCompleted': status}),
    );
  }

  // DELETE: Remove (DELETE)
  Future<void> deleteTodo(int id) async {
    final token = await _getToken();
    await http.delete(
      Uri.parse('$todoUrl/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );
  }
}
