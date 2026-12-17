import 'package:flutter/material.dart';

class AppColor {
  AppColor._(); // Prevents instantiation

  // Primary Indigo Shades
  static const Color primary = Color(0xFF3F51B5);       // Standard Indigo (500)
  static const Color primaryDark = Color(0xFF303F9F);   // Deep Indigo (700)
  static const Color primaryDarker = Color(0xFF1A237E); // Midnight Indigo (900)
  static const Color primaryLight = Color(0xFF7986CB);  // Soft Indigo (300)

  // Accent & Vibrant Indigo
  static const Color accent = Color(0xFF536DFE);        // Indigo Accent (A200)
  static const Color accentBright = Color(0xFF3D5AFE);  // Vivid Indigo (A400)
  static const Color electricIndigo = Color(0xFF4F46E5); // Modern UI Indigo

  // Backgrounds & Tints
  static const Color surfaceTint = Color(0xFFE8EAF6);   // Very Light Indigo (50)
  static const Color softBackground = Color(0xFFF3F4FC); // Subtle Indigo-tinted white
  static const Color containerFill = Color(0xFFC5CAE9); // Light Indigo (100)

  // Borders & Dividers
  static const Color border = Color(0xFF9FA8DA);        // Muted Indigo (200)
  static const Color borderSubtle = Color(0xFFD5DAF0);  // Light border tint

  // Text on Indigo
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color textIndigo = Color(0xFF283593);    // High-contrast Indigo text (800)
}
