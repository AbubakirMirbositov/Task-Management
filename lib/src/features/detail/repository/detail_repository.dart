import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class DetailRepository {
  static final String todoUrl =
      "https://6b1a452c9db001fe3a893250.mockapi.io/todo";

  static Future<void> delete(String id) async {
    try {
      final response = await http.delete(Uri.parse("$todoUrl/$id"));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        print('todo has been deleted ');
      } else {
        throw HttpException('Something went wrong');
      }
    } on TimeoutException catch (_) {
      throw TimeoutException('Slow internet connection !');
    } on SocketException catch (_) {
      throw TimeoutException('Check your internet connection !');
    } catch (error, stack) {
      throw Exception('Try again !');
    }
  }

  static Future<void> put(String id, Map<String, dynamic> data) async {
    try {
      final response = await http.put(
        Uri.parse("$todoUrl/$id"),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        print('todo has been updated');
      } else {
        throw HttpException('Something went wrong');
      }
    } on TimeoutException catch (_) {
      throw TimeoutException('Slow internet connection !');
    } on SocketException catch (_) {
      throw SocketException('Check your internet connection !');
    } catch (_) {
      throw Exception('Try again !');
    }
  }
}