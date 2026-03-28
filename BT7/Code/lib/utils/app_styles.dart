import 'package:flutter/material.dart';

class AppStyles {
  static const Color primaryDark = Color(0xFF1E3939);
  static const Color accentGold = Color(0xFFB89E67);
  static const Color buttonGreen = Color(0xFF2D5050);

  static InputDecoration customInput(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.grey),
      ),
    );
  }
}