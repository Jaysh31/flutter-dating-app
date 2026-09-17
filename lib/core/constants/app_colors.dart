import 'package:flutter/material.dart';

/// Central color palette matching the reference design:
/// warm blush background, rose/pink primary accent, near-black text.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFFF3EAE3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF7F1EC);

  static const Color primary = Color(0xFFE8385F);
  static const Color primaryDark = Color(0xFFC42248);
  static const Color primaryLight = Color(0xFFF7A6BB);

  static const Color onDark = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1B1B1F);
  static const Color textSecondary = Color(0xFF6F6B70);
  static const Color textMuted = Color(0xFFA8A3A8);

  static const Color success = Color(0xFF2FBE7A);
  static const Color info = Color(0xFF4A90D9);
  static const Color warning = Color(0xFFE0A32E);

  static const Color divider = Color(0xFFEDE4DD);
  static const Color chipDark = Color(0x99000000);
  static const Color overlayDark = Color(0x66000000);

  static const List<Color> primaryGradient = [
    Color(0xFFEE4E72),
    Color(0xFFD4295A),
  ];

  static const List<Color> ambitionCardGradient = [
    Color(0xFFE8385F),
    Color(0xFFC42248),
  ];
}
