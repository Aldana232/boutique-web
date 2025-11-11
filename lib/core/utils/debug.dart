/// Utilidades para debug y logging
class Debug {
  static bool isDebugMode = true;

  /// Imprime un mensaje solo en modo debug
  static void log(String message) {
    if (isDebugMode) {
      // ignore: avoid_print
      print('[BOUTIQUE_APP] $message');
    }
  }

  /// Imprime un mensaje de error
  static void logError(String error) {
    if (isDebugMode) {
      // ignore: avoid_print
      print('[ERROR] $error');
    }
  }

  /// Imprime información de debug con contexto
  static void logInfo(String context, String info) {
    if (isDebugMode) {
      // ignore: avoid_print
      print('[INFO - $context] $info');
    }
  }
}