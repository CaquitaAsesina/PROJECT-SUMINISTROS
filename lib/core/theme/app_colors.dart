import 'package:flutter/material.dart';

/// Paleta de colores principal de la app.
/// Centralizar los colores aqui permite mantener consistencia visual
/// y facilita cambios de marca en un solo lugar.
class AppColors {
  AppColors._();

  // Acentos principales.
  static const Color primaryRed = Color(0xFFB91C1C);
  static const Color primaryRedDark = Color(0xFF7F1D1D);
  static const Color primaryRedLight = Color(0xFFF87171);

  // Blancos y neutros
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF7F7F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFFFF5F5);
  static const Color cardBorder = Color(0xFFF2B8B5);
  static const Color glassTint = Color(0x10FFFFFF);

  // Textos
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);

  // Estados
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
  static const Color error = Color(0xFFC62828);
}
