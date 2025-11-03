import 'package:e_clone/utils/themes/custom_themes/text_theme.dart';
import 'package:flutter/material.dart';

class EAppTheme{
  EAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Colors.cyan,
    textTheme: ETextTheme.lightTextTheme,
    
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.grey[800],
    primaryColor: Colors.cyan,
    textTheme: ETextTheme.darkTextTheme,
  );
}