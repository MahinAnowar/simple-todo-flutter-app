import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'screens/task_list_screen.dart';

void main() {
  runApp(const ToDoApp());
}

/// Root widget for the To-Do List assignment app.
class ToDoApp extends StatelessWidget {
  const ToDoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: const TaskListScreen(),
    );
  }
}
