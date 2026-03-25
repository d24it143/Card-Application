import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'The Fluid Vault';
  static const String hiveBoxName = 'loyalty_cards';
  
  // Theme colors based on The Fluid Vault mockup
  static const Color primaryColor = Color(0xFF0044CC); // Deep blue
  static const Color secondaryColor = Color(0xFF00C853); // Green accent
  static const Color backgroundColor = Color(0xFFFAFAFA); // Off-white/very light grey
  static const Color surfaceColor = Colors.white;
  static const Color textPrimaryColor = Color(0xFF1E212A);
  static const Color textSecondaryColor = Color(0xFF757575);
  
  static final List<Color> cardColors = [
    const Color(0xFF0044CC), // Brand Blue
    const Color(0xFF1E88E5), // Light Blue
    const Color(0xFF43A047), // Green
    const Color(0xFFE53935), // Red
    const Color(0xFFFDD835), // Yellow
    const Color(0xFF8E24AA), // Purple
    const Color(0xFFF4511E), // Orange
    const Color(0xFF3949AB), // Indigo
  ];
}
