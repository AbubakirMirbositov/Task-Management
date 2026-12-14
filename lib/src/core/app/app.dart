import 'package:flutter/material.dart';
import 'package:todo/src/core/utils/hive_service.dart';
import 'package:todo/src/features/main/screens/mainScreen.dart';

class App extends StatelessWidget {
  final HiveService hiveService;

  const App({super.key, required this.hiveService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(hiveService: hiveService),
    );
  }
}