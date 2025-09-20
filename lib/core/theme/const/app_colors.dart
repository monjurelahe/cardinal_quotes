import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryOrange = Color(0xFFD2442D);
  static const Color lightBeige = Color(0xFFF5E6D3);
  static const Color darkBrown = Color(0xFF8B4513);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color bgColor = Color(0xFFC13B20);
  static const Color accentColor = Color.fromARGB(255, 96, 17, 5);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFE55A3D),
      Color(0xFFD2442D),
    ],
  );
}

