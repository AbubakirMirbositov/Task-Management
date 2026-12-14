import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/core/utils/hive_service.dart';
import 'package:todo/src/features/completed/cubit/do_cubit.dart';
import 'package:todo/src/features/completed/cubit/do_state.dart';

class CompletedScreen extends StatelessWidget {
  final HiveService hiveService;

  const CompletedScreen({super.key, required this.hiveService});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CompletedCubit(hiveService)..getCompletedTasks(),
      child: BlocBuilder<CompletedCubit, CompletedState>(
        builder: (context, state) {
          final tasks = state is CompletedSuccess ? state.tasks : [];

          return Scaffold(
            backgroundColor: const Color(0xFFF6F8FC),
            body: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFE8F7EE),
                    Color(0xFFF6F8FC),
                  ],
                  stops: [0.0, 0.35],
                ),
              ),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Completed',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: Color(0xFF1A1C2E),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.85),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFF00A845).withOpacity(0.18),
                              ),
                            ),
                            child: Text(
                              '${tasks.length} done',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF00A845),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: tasks.isEmpty
                          ? Center(
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 32),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 20,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
border: Border.all(
                                    color: const Color(0xFFE2ECE6),
                                  ),
                                ),
                                child: Text(
                                  'Tap the circle on a task to finish it',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                              itemCount: tasks.length,
                              itemBuilder: (context, index) {
                                final entry =
                                    hiveService.finish.keys.elementAt(index);
                                return buildTaskCard(
                                    context, entry, tasks[index]);
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildImage(dynamic key, dynamic task) {
    final stored = hiveService.finish.get(key);
    String image = '';

    if (stored is Map && stored['image'] != null) {
      image = stored['image'].toString();
    } else if (task is Map && task['image'] != null) {
      image = task['image'].toString();
    }

    if (image.isEmpty) return const SizedBox();

    try {
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.memory(
            base64Decode(image),
            width: double.infinity,
            height: 150,
            fit: BoxFit.cover,
            gaplessPlayback: true,
          ),
        ),
      );
    } catch (_) {
      return const SizedBox();
    }
  }

  Widget buildTaskCard(BuildContext context, dynamic key, dynamic task) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFF00C853).withOpacity(0.18),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A1C2E).withOpacity(0.045),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: const Color(0xFF00C853).withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF00E676),
                    Color(0xFF00B248),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
 mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    task['do'].toString(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.2,
                      color: Color(0xFF1A1C2E),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F7EE),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          task['time'].toString(),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF00A845),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F5FA),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          task['finishing'].toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  buildImage(key, task),
                ],
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: () => context.read<CompletedCubit>().removeTask(key),
              child: const Icon(
                Icons.check_circle_rounded,
                size: 32,
                color: Color(0xFF00C853),
              ),
            ),
          ],
        ),
      ),
    );
  }
}