import 'package:flutter/material.dart';

/// Central place for the colours used across the To-Do List UI.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFFFCFCFE);
  static const Color cardBackground = Colors.white;
  static const Color primary = Color(0xFF6A4DF4);

  static const Color titleText = Color(0xFF1C1C2E);
  static const Color subtitleText = Color(0xFF9A9AAE);

  // Status badge colours.
  static const Color doneText = Color(0xFF6A4DF4);
  static const Color doneBackground = Color(0xFFEDE9FF);

  static const Color inProgressText = Color(0xFFF5784F);
  static const Color inProgressBackground = Color(0xFFFFEDE6);

  static const Color todoText = Color(0xFF3D8BFD);
  static const Color todoBackground = Color(0xFFE7F1FF);

  // Icon badge colours.
  static const Color pinkBadge = Color(0xFFFCE1EE);
  static const Color pinkIcon = Color(0xFFEC6CA0);

  static const Color purpleBadge = Color(0xFFE7E2FF);
  static const Color purpleIcon = Color(0xFF6A4DF4);

  static const Color orangeBadge = Color(0xFFFFE9D6);
  static const Color orangeIcon = Color(0xFFF5A04F);
}
