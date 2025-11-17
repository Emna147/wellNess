import 'package:flutter/material.dart';

class FitnessAppTheme {
  FitnessAppTheme._();
  static const Color nearlyWhite = Color(0xFFFFFDF5); // Base White
  static const Color white = Color(0xFFFFFDF5); // Base White
  static const Color background = Color(0xFFFFFDF5); // Base White
  static const Color nearlyDarkBlue = Color(0xFF364C84); // Dark Blue

  static const Color nearlyBlue = Color(0xFF95B1EE); // Light Blue
  static const Color nearlyBlack = Color(0xFF364C84); // Dark Blue
  static const Color grey = Color(0xFF95B1EE); // Light Blue (lighter version)
  static const Color dark_grey = Color(0xFF364C84); // Dark Blue

  static const Color darkText = Color(0xFF364C84); // Dark Blue
  static const Color darkerText = Color(0xFF364C84); // Dark Blue
  static const Color lightText = Color(0xFF95B1EE); // Light Blue
  static const Color deactivatedText = Color(0xFF95B1EE); // Light Blue (with opacity)
  static const Color dismissibleBackground = Color(0xFFE7F1A8); // Light Green
  static const Color spacer = Color(0xFFE7F1A8); // Light Green
  static const String fontName = 'Roboto';

  static const TextTheme textTheme = TextTheme(
    headlineMedium: display1,
    headlineSmall: headline,
    titleLarge: title,
    titleSmall: subtitle,
    bodyMedium: body2,
    bodyLarge: body1,
    bodySmall: caption,
  );

  static const TextStyle display1 = TextStyle(
    fontFamily: fontName,
    fontWeight: FontWeight.bold,
    fontSize: 36,
    letterSpacing: 0.4,
    height: 0.9,
    color: darkerText,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: fontName,
    fontWeight: FontWeight.bold,
    fontSize: 24,
    letterSpacing: 0.27,
    color: darkerText,
  );

  static const TextStyle title = TextStyle(
    fontFamily: fontName,
    fontWeight: FontWeight.bold,
    fontSize: 16,
    letterSpacing: 0.18,
    color: darkerText,
  );

  static const TextStyle subtitle = TextStyle(
    fontFamily: fontName,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    letterSpacing: -0.04,
    color: darkText,
  );

  static const TextStyle body2 = TextStyle(
    fontFamily: fontName,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    letterSpacing: 0.2,
    color: darkText,
  );

  static const TextStyle body1 = TextStyle(
    fontFamily: fontName,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    letterSpacing: -0.05,
    color: darkText,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: fontName,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    letterSpacing: 0.2,
    color: lightText, // was lightText
  );
}
