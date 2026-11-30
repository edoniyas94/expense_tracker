import 'package:flutter/material.dart';

class AppColors {
  static const purple = Color(0xFF5B2EE5);
  static const violet = Color(0xFF9B4DF2);
  static const pink = Color(0xFFF25FA8);
  static const background = Color(0xFFF8F6FD);
  static const ink = Color(0xFF1E1337);
  static const muted = Color(0xFF7A6FA0);
  static const expense = Color(0xFFE5384F);
  static const income = Color(0xFF12A06B);
  static const bills = Colors.blue;
}

const appGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [AppColors.purple, AppColors.violet, AppColors.pink],
);
final currencyNotifier = ValueNotifier<String>('ETB');

String get currencyCode => currencyNotifier.value;
