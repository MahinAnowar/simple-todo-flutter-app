import 'package:flutter/material.dart';

import '../app_colors.dart';

/// The lifecycle state of a task, each carrying its own badge styling.
enum TaskStatus {
  done('Done', AppColors.doneText, AppColors.doneBackground),
  inProgress(
      'In Progress', AppColors.inProgressText, AppColors.inProgressBackground),
  todo('To-do', AppColors.todoText, AppColors.todoBackground);

  const TaskStatus(this.label, this.textColor, this.backgroundColor);

  final String label;
  final Color textColor;
  final Color backgroundColor;
}

/// A single to-do item shown on the task list screen.
class Task {
  const Task({
    required this.id,
    required this.title,
    required this.time,
    required this.status,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
  });

  final String id;
  final String title;
  final String time;
  final TaskStatus status;
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
}

/// Static sample data used to populate the list (no database needed).
const List<Task> sampleTasks = [
  Task(
    id: '01',
    title: 'Market Research',
    time: '10:00 AM (10 minutes ago)',
    status: TaskStatus.done,
    icon: Icons.cake_rounded,
    iconColor: AppColors.pinkIcon,
    iconBackground: AppColors.pinkBadge,
  ),
  Task(
    id: '02',
    title: 'Competitive Analysis',
    time: '12:00 PM',
    status: TaskStatus.inProgress,
    icon: Icons.cake_rounded,
    iconColor: AppColors.pinkIcon,
    iconBackground: AppColors.pinkBadge,
  ),
  Task(
    id: '03',
    title: 'Create Low-fidelity Wireframe',
    time: '07:00 PM',
    status: TaskStatus.todo,
    icon: Icons.person_rounded,
    iconColor: AppColors.purpleIcon,
    iconBackground: AppColors.purpleBadge,
  ),
  Task(
    id: '04',
    title: 'How to pitch a Design Sprint',
    time: '09:00 PM',
    status: TaskStatus.todo,
    icon: Icons.shopping_bag_rounded,
    iconColor: AppColors.orangeIcon,
    iconBackground: AppColors.orangeBadge,
  ),
];
