import 'package:flutter/material.dart';
import 'package:todo/src/core/utils/hive_service.dart';

import 'package:todo/src/features/completed/screens/do_screen.dart';
import 'package:todo/src/features/home/screens/home_screen.dart';


class MainState {
  int index;
  final HiveService hiveService;
  late final List<Widget> pages;

  MainState({this.index = 0, required this.hiveService}) {
    pages = [
      HomeScreen(hiveService: hiveService),
      CompletedScreen(hiveService: hiveService),
    ];
  }
}
