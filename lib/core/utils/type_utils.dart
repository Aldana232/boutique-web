/// Utilidades para manejo seguro de tipos y validaciones
class TypeUtils {
  /// Verifica si un valor es un string no vacío de manera segura
  static bool isNonEmptyString(dynamic value) {
    if (value == null) return false;
    if (value is! String) return false;
    return value.trim().isNotEmpty;
  }
  
  /// Convierte cualquier valor a string de manera segura
  static String safeString(dynamic value) {
    if (value == null) return '';
    return value.toString();
  }
  
  /// Verifica si un valor es válido para usar como URL de imagen
  static bool isValidImageUrl(dynamic value) {
    if (!isNonEmptyString(value)) return false;
    final url = value.toString().toLowerCase();
    return url.startsWith('http://') || url.startsWith('https://');
  }
  
  /// Verifica si un valor representa "verdadero" de manera segura
  static bool safeBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is String) {
      final lowerValue = value.toLowerCase();
      return lowerValue == 'true' || lowerValue == '1';
    }
    if (value is num) return value != 0;
    return false;
  }
  
  /// Obtiene un valor nullable de manera segura
  static T? safeNullable<T>(dynamic value) {
    if (value == null) return null;
    if (value is T) return value;
    return null;
  }
}