import 'package:flutter/material.dart';
import 'package:todo/src/core/app/app.dart';
import 'package:todo/src/core/utils/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final hiveService = HiveService();
  await hiveService.init();
  runApp(App(hiveService: hiveService));
}