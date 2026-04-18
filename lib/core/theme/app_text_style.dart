import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyle {
  // Logo / Header Style
  static const TextStyle logoStyle = TextStyle(
    fontFamily: 'Lobster',
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle splashLogo = TextStyle(
    fontFamily: 'Lobster',
    fontSize: 60,
    color: AppColors.white,
    fontWeight: FontWeight.bold,
    fontStyle: FontStyle.italic,
  );

  // General Text
  static const TextStyle h1 = TextStyle(
    fontSize: 16,
    color: AppColors.textPrimary,
    fontFamily: 'Poppins',
  );

  static const TextStyle productTitle = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 16,
    fontFamily: 'Poppins',
  );

  static const TextStyle categoryItem = TextStyle(
    fontWeight: FontWeight.bold,
    fontFamily: 'Poppins',
  );
}