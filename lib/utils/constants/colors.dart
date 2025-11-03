import 'package:flutter/material.dart';

class EColors {
  // App theme colors
  static const Color primary = Color(0xff84d8e3);
  static const Color secondary = Colors.yellow;
  static const Color accent = Colors.orange;
  

  // Text colors
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textWhite = Colors.white;

  //Gradients
  static const Gradient linearGradient = LinearGradient(
    colors: [Color(0xff84d8e3), Color(0xfff3fcf9)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            
  );
  static const Gradient appBarGradient = LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.topRight,
                  colors: [Color(0xff84d8e3), Color(0xffa5e6ce)]);
  static const Gradient buttonGradient = LinearGradient(
    colors: [Color.fromARGB(255, 238, 221, 66), Color.fromARGB(255, 236, 170, 72)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            
  );
  static const Gradient greybuttonGradient = LinearGradient(
    colors: [Colors.white, Colors.grey],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            
  );

  // Background colors
  static const Color light = Color(0xFFF6F6F6);
  static const Color dark = Color(0xFF272727);
  static const Color primaryBackground = Color(0xFFF3F5FF);

  // Background Container colors
  static const Color lightContainer = Color(0xFFF6F6F6);
  static Color darkContainer = EColors.white.withOpacity(0.1);

  // Button colors
  static Color buttonPrimary = Colors.yellow.shade800;
  static const Color buttonSecondary = Colors.orange;
  static const Color buttonDisabled = Color(0xFFC4C4C4);

  // Border colors
  static const Color borderPrimary = Color(0xFFD9D9D9);
  static const Color borderSecondary = Color(0xFFE6E6E6);

  // Error and validation colors
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF1976D2);

  // Neutral Shades
  static const Color black = Color(0xFF232323);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Color(0xFFE0E0E0);
  static const Color softGrey = Color(0xFFF4F4F4);
  static const Color lightGrey = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);

}



