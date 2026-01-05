import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config/api_config.dart';

class TaskService {
  static Future<List<Map<String, dynamic>>> getTasks() async {
    final res = await http.get(
      Uri.parse("${ApiConfig.baseUrl}?select=*"),
      headers: ApiConfig.headers,
    );
    final List<dynamic> decoded = jsonDecode(res.body);
    return decoded.cast<Map<String, dynamic>>(); 
  }

  static Future<void> addTask(Map<String, dynamic> body) async {
    await http.post(
      Uri.parse(ApiConfig.baseUrl),
      headers: ApiConfig.headers,
      body: jsonEncode(body),
    );
  }

  static Future<void> updateTask(int id, Map<String, dynamic> body) async {
    await http.patch(
      Uri.parse("${ApiConfig.baseUrl}?id=eq.$id"),
      headers: ApiConfig.headers,
      body: jsonEncode(body),
    );
  }
}
