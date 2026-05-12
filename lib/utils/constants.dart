import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryTeal = Color(0xFF3D8B6E);
  static const Color importantRed = Color(0xFFD94040);
  static const Color normalGreen = Color(0xFF4CAF50);
  static const Color background = Color(0xFFF2F4F3);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF888888);
}

class AppStyles {
  static const String appName = 'Agenda Nusantara';
  static const String tagline = 'Kelola tugasmu, raih harimu';

  static TextStyle headingLarge = const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle headingMedium = const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle bodyText = const TextStyle(
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  static TextStyle subtitleText = const TextStyle(
    fontSize: 12,
    color: AppColors.textSecondary,
  );

  static TextStyle badgeText = const TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}
