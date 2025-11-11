import 'package:flutter/material.dart';

/// Utilidades para colores que reemplazan métodos deprecados
extension ColorExtensions on Color {
  /// Reemplaza el método deprecado withOpacity
  Color withAlpha(double alpha) {
    return withValues(alpha: alpha);
  }
}

/// Utilidades de color estáticas
class ColorUtils {
  /// Aplica transparencia a un color usando el nuevo método withValues
  static Color withOpacity(Color color, double opacity) {
    return color.withValues(alpha: opacity);
  }
  
  /// Crea un color con alpha específico
  static Color fromARGB(int alpha, int red, int green, int blue) {
    return Color.fromARGB(alpha, red, green, blue);
  }
}