
import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'package:http/http.dart' as http;

class HomeRepository {
  final String baseUrl =
      'https://6b1a452c9db001fe3a893250.mockapi.io/todo';

  Future<List<dynamic>> getTasks() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Something went wrong');
      }
    } on TimeoutException {
      throw Exception('Slow internet connection');
    } on SocketException {
      throw Exception('No internet connection');
    }
  }

  Future<void> addTask(Map<String, String> task) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(task),
      );

      if (response.statusCode < 200 || response.statusCode > 299) {
        throw Exception('Failed to add task');
      }
    } on TimeoutException {
      throw Exception('Slow internet connection');
    } on SocketException {
      throw Exception('No internet connection');
    }
  }
}
