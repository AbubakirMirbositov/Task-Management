import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:todo/src/features/detail/widget/delete_widget.dart';

class DetailScreen extends StatelessWidget {
  final Map<String, dynamic> task;

  const DetailScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon:  Icon(Icons.delete_outline_sharp, color: Color(0xFFE53935)),
            onPressed: () {
              DeleteTaskDialog.show(context, task['id'].toString());
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (task['image'].toString().isNotEmpty)
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                        child: Image.memory(
                          base64Decode(task['image']),
                          height: 240,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stack) => const SizedBox(),
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        task['do'].toString(),
                        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.schedule_rounded, color: Color(0xFF3D5AFE)),
                        const SizedBox(width: 10),
                        Text('Start: ${task['time']}'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.event_available_rounded, color: Color(0xFFE53935)),
                        const SizedBox(width: 10),
                        Expanded(child: Text('Finish: ${task['finishing']}')),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}