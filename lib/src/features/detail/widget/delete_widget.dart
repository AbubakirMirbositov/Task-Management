import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toastification/toastification.dart';
import 'package:todo/src/features/detail/cubit/detail_state.dart';

class DeleteTaskDialog extends StatelessWidget {
  final VoidCallback? onDelete;
  final String id;

  const DeleteTaskDialog({super.key, this.onDelete, required this.id});

  static Future<bool?> show(BuildContext context, String id) {
    return showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => DeleteTaskDialog(id: id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dialogColor = isDark ? const Color(0xFF1C1C1E) : Colors.white;
    final secondaryTextColor = isDark
        ? Colors.grey.shade400
        : Colors.grey.shade600;
    final cancelBgColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : const Color(0xFFF2F2F7);

    return Dialog(
      backgroundColor: dialogColor,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: BlocProvider(
        create: (context) => DetailCubit(),
        child: BlocConsumer<DetailCubit, DetailState>(
          listener: (context, state) {
            if (state is DetailErrorState) {
              Navigator.pop(context);
              Navigator.pop(context);
              Toastification().show(
                type: ToastificationType.error,
                style: ToastificationStyle.minimal,
                title: Text('Could not delete the task try again !'),
              );
            } else if (state is DetailDeletedState) {
              Navigator.pop(context);
              Navigator.pop(context, true);
              Toastification().show(
                type: ToastificationType.success,
                style: ToastificationStyle.minimal,
                title: Text('The task has been deleted'),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF2D55).withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.delete_outline_rounded,
                      size: 28,
                      color: Color(0xFFFF2D55),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Delete Task?',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.daiBannaSil(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This task will be permanently removed. This action cannot be undone.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: secondaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          style: TextButton.styleFrom(
                            backgroundColor: cancelBgColor,
                            foregroundColor: isDark
                                ? Colors.white
                                : Colors.black87,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextButton(
                          onPressed: state is DetailLoadingState
                              ? CircularProgressIndicator.adaptive
                              : () {
                                  context.read<DetailCubit>().delete(id);
                                },
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(0xFFFF2D55),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: state is DetailLoadingState
                              ? Transform.scale(
                                  scale: 0.8,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  'Delete',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}