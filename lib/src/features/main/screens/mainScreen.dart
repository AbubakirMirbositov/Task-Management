import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/core/utils/hive_service.dart';
import 'package:todo/src/core/widgets/add_widget.dart';
import 'package:todo/src/features/home/cubit/home_cubit.dart';
import 'package:todo/src/features/home/repository/home_repository.dart';
import 'package:todo/src/features/main/cubit/main_cubit.dart';
import 'package:todo/src/features/main/cubit/main_state.dart';

class MainScreen extends StatelessWidget {
  final HiveService hiveService;

  const MainScreen({super.key, required this.hiveService});

  Future<void> openAddSheet(BuildContext context) async {
    final homeCubit = context.read<HomeCubit>();

    final task = await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddTaskWidget(),
    );

    if (task != null) {
      homeCubit.addTask(task);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => MainCubit(hiveService)),
        BlocProvider(
          create: (context) => HomeCubit(HomeRepository(), hiveService)..getTasks(),
        ),
      ],
      child: BlocBuilder<MainCubit, MainState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: state.pages[state.index],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: state.index == 0 ? 0 : 2,
              selectedItemColor: const Color(0xFF3D5AFE),
              onTap: (index) {
                if (index == 1) {
                  openAddSheet(context);
                } else if (index == 0) {
                  context.read<MainCubit>().changePage(0);
                } else {
                  context.read<MainCubit>().changePage(1);
                }
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.add_circle, size: 36),
                  label: 'Add',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.check_circle_outline),
                  activeIcon: Icon(Icons.check_circle),
                  label: 'Completed',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}