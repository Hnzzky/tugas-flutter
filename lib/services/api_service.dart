import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:3000/api';

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<void> deleteToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    return jsonDecode(response.body);
  }

  Future<String?> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      await saveToken(data['token']);
      return data['token'];
    } else {
      final data = jsonDecode(response.body);
      throw Exception(data['message'] ?? 'Login gagal');
    }
  }

  Future<List<Note>> getNotes() async {
    final token = await getToken();
    final response = await http.get(
      Uri.parse('$baseUrl/notes'),
      headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Note.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil data notes');
    }
  }

  Future<void> createNote(String title) async {
    final token = await getToken();
    final response = await http.post(
      Uri.parse('$baseUrl/notes'),
      headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $token'},
      body: jsonEncode({'title': title}),
    );
    if (response.statusCode != 200) throw Exception('Gagal menambah note');
  }

  Future<void> updateNote(int id, String title) async {
    final token = await getToken();
    final response = await http.put(
      Uri.parse('$baseUrl/notes/$id'),
      headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $token'},
      body: jsonEncode({'title': title}),
    );
    if (response.statusCode != 200) throw Exception('Gagal mengupdate note');
  }

  Future<void> deleteNote(int id) async {
    final token = await getToken();
    final response = await http.delete(
      Uri.parse('$baseUrl/notes/$id'),
      headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $token'},
    );
    if (response.statusCode != 200) throw Exception('Gagal menghapus note');
  }
}