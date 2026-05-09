import 'package:flutter/material.dart';

class AppColors {
  // Pastel color palette
  static const Color primary = Color(0xFF8C9EFF); // Soft Blue / Lavender
  static const Color secondary = Color(0xFFB39DDB); // Lavender
  static const Color background = Color(0xFFF3F4F6); // Light Gray Background
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF2D3748);
  static const Color textSecondary = Color(0xFF718096);
  static const Color accent = Color(0xFFFFB74D); // Soft Orange for accent
  
  // Mood colors
  static const Color moodHappy = Color(0xFFFFD54F);
  static const Color moodNeutral = Color(0xFF90CAF9);
  static const Color moodSad = Color(0xFFB0BEC5);
  static const Color moodStressed = Color(0xFFE57373);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
