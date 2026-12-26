import 'package:flutter/material.dart';

class RyZeColors {
  // Primary palette
  static const Color electricBlue = Color(0xFF2979FF);
  static const Color deepNavy = Color(0xFF071426);
  static const Color cyan = Color(0xFF00D9FF);
  static const Color purple = Color(0xFF8657FF);
  static const Color lightBg = Color(0xFFF4F8FF);
  static const Color darkBg = Color(0xFF050914);

  // Extended palette
  static const Color darkSurface = Color(0xFF0A1628);
  static const Color darkCard = Color(0xFF0F1D32);
  static const Color darkCardLight = Color(0xFF162844);
  static const Color neonGlow = Color(0xFF00E5FF);
  static const Color magenta = Color(0xFFFF2D78);
  static const Color success = Color(0xFF00E676);
  static const Color warning = Color(0xFFFFB300);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [electricBlue, purple],
  );

  static const LinearGradient cyanGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [cyan, electricBlue],
  );

  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0A0E27), Color(0xFF050914)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A2342), Color(0xFF0F1729)],
  );

  static const LinearGradient purpleGlow = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF8657FF), Color(0xFF2979FF)],
  );
}
