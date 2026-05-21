import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../models/task.dart';

/// A card on the task list showing the id, title, scheduled time and status.
class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'ID: ${task.id}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.subtitleText,
                  ),
                ),
              ),
              _IconBadge(task: task),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            task.title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppColors.titleText,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.access_time_filled_rounded,
                size: 16,
                color: AppColors.primary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  task.time,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.subtitleText,
                  ),
                ),
              ),
              _StatusBadge(status: task.status),
            ],
          ),
        ],
      ),
    );
  }
}

/// The rounded coloured square that holds the task-group icon.
class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: task.iconBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(task.icon, size: 18, color: task.iconColor),
    );
  }
}

/// The pill that shows the current [TaskStatus].
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final TaskStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: status.backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: status.textColor,
        ),
      ),
    );
  }
}
