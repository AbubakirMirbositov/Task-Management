import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/core/utils/hive_service.dart';
import 'package:todo/src/core/widgets/add_card_widget.dart';
import 'package:todo/src/features/detail/screens/detail_screen.dart';
import 'package:todo/src/features/home/cubit/home_cubit.dart';
import 'package:todo/src/features/home/cubit/home_state.dart';

class HomeScreen extends StatelessWidget {
  final HiveService hiveService;

  const HomeScreen({super.key, required this.hiveService});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF6F8FC),
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFEEF2FF),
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
                          'My tasks',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            color: Color(0xFF1A1C2E),
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (state is HomeSuccess)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.85),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color:
                                    const Color(0xFF3D5AFE).withOpacity(0.15),
                              ),
                            ),
                            child: Text(
                              '${state.tasks.length} tasks',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF3D5AFE),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Expanded(child: buildBody(context, state)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildBody(BuildContext context, HomeState state) {
    if (state is HomeLoading || state is HomeInitial) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF3D5AFE)),
      );
    }

    if (state is HomeError) {
      return Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
 boxShadow: [
              BoxShadow(
                color: const Color(0xFF1A1C2E).withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                state.message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF1A1C2E),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.read<HomeCubit>().getTasks(),
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFFEDF0FF),
                  foregroundColor: const Color(0xFF3D5AFE),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Try again',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (state is HomeSuccess) {
      return RefreshIndicator(
        color: const Color(0xFF3D5AFE),
        backgroundColor: Colors.white,
        onRefresh: () => context.read<HomeCubit>().getTasks(),
        child: state.tasks.isEmpty
            ? ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: 160),
                  Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 32),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFE4E8F5)),
                      ),
                      child: Text(
                        'No tasks yet. Tap + to add one',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 90),
                itemCount: state.tasks.length,
                itemBuilder: (context, index) {
                  final task = state.tasks[index];
                  final key = task['id'];
                  return GestureDetector(
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(
                            task: Map<String, dynamic>.from(task as Map),
                          ),
                        ),
                      );
                      if (result == true && context.mounted) {
                        context.read<HomeCubit>().getTasks();
                      }
                    },
child: TaskCard(
                      task: task,
                      isDone: hiveService.finish.containsKey(key),
                      onToggle: () =>
                          context.read<HomeCubit>().toggleTask(key, task as Map),
                    ),
                  );
                },
              ),
      );
    }

    return const SizedBox();
  }
}