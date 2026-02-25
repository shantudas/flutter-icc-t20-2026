import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primaryBlue = Color(0xFF488DD2);
  static const Color lightBlue = Color(0xFDD0E5F6);
  static const Color darkBlue = Color(0xFF357ABD);

  // Background colors
  static const Color background = Color(0xFFEBEEF3);
  static const Color cardBackground = Colors.white;
  static const Color surfaceLight = Color(0xFFEFF6FC);

  // Text colors
  static const Color textPrimary = Color(0xFF073155);
  static const Color textSecondary = Color(0xFF708A98);
  static const Color textWhite = Colors.white;
  static const Color textBlue = Color(0xFF5B9FD8);

  // Status colors
  static const Color liveIndicator = Color(0xFFFF3D3D);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);

  // UI elements
  static const Color divider = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFD0D0D0);
  static const Color iconGrey = Color(0xFF9E9E9E);
  static const Color shadow = Color(0x1A000000);

  // Tab colors
  static const Color tabSelected = Color(0xFF488DD2);
  static const Color tabUnselected = Color(0xFF6B7589);
  static const Color tabBackground = Color(0xFDD0E5F6);

  // Betting odds colors
  static const Color oddsBackground = Color(0xFFF0F4F8);
  static const Color oddsText = Color(0xFF2C3E50);

  // Lock/Locked state
  static const Color lockIcon = Color(0xFFA5BACA);

  // Overlay colors
  static const Color overlay = Color(0x33000000);
  static const Color transparentBlack = Color(0x33000000);

  // Gradient colors
  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
  );

  // Additional colors from design
  static const Color scoreText = Color(0xFF073155);
  static const Color dateText = Color(0xFF8B8B8B);
  static const Color groupText = Color(0xFF7A8A99);
}
