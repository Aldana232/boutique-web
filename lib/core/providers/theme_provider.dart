import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider para manejar el estado del tema de la aplicación
/// Permite cambiar entre tema claro y oscuro de forma global
class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'isDarkMode';
  bool _isDarkMode = false;
  bool _isInitialized = false;

  /// Getter para obtener el estado actual del tema
  bool get isDarkMode => _isDarkMode;
  
  /// Getter para verificar si el provider ya se inicializó
  bool get isInitialized => _isInitialized;

  /// Getter para obtener el modo de tema actual
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  /// Constructor que inicializa el tema desde las preferencias guardadas
  ThemeProvider() {
    _loadThemeFromPreferences();
  }

  /// Carga la preferencia de tema desde SharedPreferences
  Future<void> _loadThemeFromPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isDarkMode = prefs.getBool(_themeKey) ?? false;
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      // En caso de error, usar tema claro por defecto
      _isDarkMode = false;
      _isInitialized = true;
      notifyListeners();
    }
  }

  /// Cambia el tema y guarda la preferencia
  Future<void> toggleTheme({bool? isDark}) async {
    // Si se especifica un valor, usarlo; si no, alternar
    _isDarkMode = isDark ?? !_isDarkMode;
    
    // Guardar en SharedPreferences
    await _saveThemeToPreferences();
    
    // Notificar a los listeners
    notifyListeners();
  }

  /// Guarda la preferencia de tema en SharedPreferences
  Future<void> _saveThemeToPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_themeKey, _isDarkMode);
    } catch (e) {
      // En caso de error, continuar sin guardar
      // La preferencia se mantendrá en memoria durante la sesión
    }
  }

  /// Establece el tema específico sin alternar
  Future<void> setTheme(bool isDark) async {
    if (_isDarkMode != isDark) {
      await toggleTheme(isDark: isDark);
    }
  }

  /// Resetea el tema a claro y elimina las preferencias guardadas
  Future<void> resetTheme() async {
    _isDarkMode = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_themeKey);
    } catch (e) {
      // Continuar sin eliminar la preferencia si hay error
    }
    notifyListeners();
  }

  /// Obtiene información del estado actual del tema
  Map<String, dynamic> getThemeInfo() {
    return {
      'isDarkMode': _isDarkMode,
      'isInitialized': _isInitialized,
      'themeMode': themeMode.toString(),
      'themeName': _isDarkMode ? 'Oscuro' : 'Claro',
    };
  }
}