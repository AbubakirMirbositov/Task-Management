import 'dart:convert';
import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final dynamic task;
  final bool isDone;
  final VoidCallback onToggle;

  const TaskCard({
    super.key,
    required this.task,
    required this.isDone,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final image = task['image']?.toString() ?? '';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFFFAFBFD) : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isDone
              ? const Color(0xFF00C853).withOpacity(0.25)
              : const Color(0xFFE8ECF7),
          width: 1.2,
        ),
        boxShadow: isDone
            ? []
            : [
                BoxShadow(
                  color: const Color(0xFF1A1C2E).withOpacity(0.045),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
                BoxShadow(
                  color: const Color(0xFF3D5AFE).withOpacity(0.03),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            _SideLine(isDone: isDone),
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
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.2,
                      decoration: isDone ? TextDecoration.lineThrough : null,
                      decorationColor: Colors.grey.shade400,
                      color: isDone
                          ? Colors.grey.shade500
                          : const Color(0xFF1A1C2E),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _Chip(
                        text: task['time'].toString(),
                        background: isDone
                            ? const Color(0xFFE8F5E9)
                            : const Color(0xFFEDF0FF),
                        color: isDone
                            ? const Color(0xFF00A844)
                            : const Color(0xFF3D5AFE),
                        weight: FontWeight.w700,
                      ),
                      _Chip(
                        text: task['finishing'].toString(),
                        background: const Color(0xFFF3F5FA),
                        color: isDone
                            ? Colors.grey.shade400
                            : Colors.grey.shade700,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                  if (image.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _TaskImage(base64: image, isDone: isDone),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: onToggle,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  isDone
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  key: ValueKey(isDone),
                  size: 32,
                  color: isDone
                      ? const Color(0xFF00C853)
                      : const Color(0xFFB8C2D8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskImage extends StatelessWidget {
  final String base64;
  final bool isDone;

  const _TaskImage({required this.base64, required this.isDone});

  @override
  Widget build(BuildContext context) {
    try {
      return ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Opacity(
          opacity: isDone ? 0.5 : 1,
          child: Image.memory(
            base64Decode(base64),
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
}

class _SideLine extends StatelessWidget {
  final bool isDone;

  const _SideLine({required this.isDone});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDone
              ? const [Color(0xFF00E676), Color(0xFF00B248)]
              : const [Color(0xFF3D5AFE), Color(0xFF8C9EFF)],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  final Color background;
  final Color color;
  final FontWeight weight;

  const _Chip({
    required this.text,
    required this.background,
    required this.color,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 12, fontWeight: weight, color: color),
      ),
    );
  }
}
