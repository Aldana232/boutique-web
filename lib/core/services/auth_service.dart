import 'package:flutter/foundation.dart';
import '../utils/debug.dart';

class AuthService extends ChangeNotifier {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // Datos del cliente actual (simulado)
  String? _clienteId;
  String? _clienteNombre;
  String? _clienteEmail;
  String? _clienteTelefono;
  String? _clienteFoto;
  bool _isLoggedIn = false;

  // Getters
  String? get clienteId => _clienteId;
  String? get clienteNombre => _clienteNombre;
  String? get clienteEmail => _clienteEmail;
  String? get clienteTelefono => _clienteTelefono;
  String? get clienteFoto => _clienteFoto;
  bool get isLoggedIn => _isLoggedIn;

  // Simular login automático con usuario por defecto
  void autoLogin() {
    _clienteId = 'cliente_001'; // ID fijo para el cliente
    _clienteNombre = 'María González';
    _clienteEmail = 'maria.gonzalez@email.com';
    _clienteTelefono = '+1 (555) 123-4567';
    _clienteFoto = null; // Explícitamente null por defecto
    _isLoggedIn = true;
    
    Debug.logInfo('Auth', '🔐 Auto-login completed:');
    Debug.logInfo('Auth', '   Cliente ID: $_clienteId');
    Debug.logInfo('Auth', '   Nombre: $_clienteNombre');
    Debug.logInfo('Auth', '   Email: $_clienteEmail');
    Debug.logInfo('Auth', '   Teléfono: $_clienteTelefono');
    Debug.logInfo('Auth', '   Foto: $_clienteFoto');
    
    notifyListeners();
  }

  // Login manual (para uso futuro)
  Future<bool> login(String email, String password) async {
    try {
      // Simular delay de red
      await Future.delayed(const Duration(milliseconds: 1000));
      
      // Simular validación (acepta cualquier email/password por ahora)
      if (email.isNotEmpty && password.isNotEmpty) {
        _clienteId = 'cliente_001';
        _clienteNombre = _extractNameFromEmail(email);
        _clienteEmail = email;
        _clienteTelefono = null;
        _clienteFoto = null;
        _isLoggedIn = true;
        
        Debug.logInfo('Auth', '🔐 Login successful for: $_clienteNombre');
        notifyListeners();
        return true;
      }
      
      return false;
    } catch (e) {
      Debug.logError('❌ Login error: $e');
      return false;
    }
  }

  // Logout
  void logout() {
    _clienteId = null;
    _clienteNombre = null;
    _clienteEmail = null;
    _clienteTelefono = null;
    _clienteFoto = null;
    _isLoggedIn = false;
    
    Debug.logInfo('Auth', '� User logged out');
    notifyListeners();
  }

  // Extraer nombre del email para simulación
  String _extractNameFromEmail(String email) {
    final parts = email.split('@');
    if (parts.isNotEmpty) {
      final name = parts[0].replaceAll('.', ' ').split(' ');
      return name.map((word) => word.isEmpty ? '' : word[0].toUpperCase() + word.substring(1)).join(' ');
    }
    return 'Usuario';
  }

  // Obtener un cliente ID por defecto si no hay login
  String getDefaultClienteId() {
    if (_isLoggedIn && _clienteId != null) {
      return _clienteId!;
    }
    
    // Cliente por defecto para testing
    return 'cliente_001';
  }

  // Obtener información completa del cliente
  Map<String, dynamic> getClienteInfo() {
    return {
      'id': getDefaultClienteId(),
      'nombre': _clienteNombre ?? 'María González',
      'email': _clienteEmail ?? 'maria.gonzalez@email.com',
      'telefono': (_clienteTelefono?.isNotEmpty == true) ? _clienteTelefono : null,
      'foto': (_clienteFoto?.isNotEmpty == true) ? _clienteFoto : null,
      'isLoggedIn': _isLoggedIn,
    };
  }

  // Asegurar que hay un cliente activo
  void ensureClienteActive() {
    if (!_isLoggedIn || _clienteId == null) {
      Debug.logInfo('Auth', '⚠️ No active client, performing auto-login...');
      autoLogin();
    }
  }

  // Actualizar perfil del usuario
  Future<bool> updateProfile({
    String? nombre,
    String? email,
    String? telefono,
    String? foto,
  }) async {
    try {
      // Simular delay de actualización
      await Future.delayed(const Duration(milliseconds: 1000));

      // Actualizar datos
      if (nombre != null) _clienteNombre = nombre;
      if (email != null) _clienteEmail = email;
      if (telefono != null) _clienteTelefono = telefono;
      if (foto != null) _clienteFoto = foto;

      Debug.logInfo('Auth', '👤 Profile updated:');
      Debug.logInfo('Auth', '   Nombre: $_clienteNombre');
      Debug.logInfo('Auth', '   Email: $_clienteEmail');
      Debug.logInfo('Auth', '   Teléfono: $_clienteTelefono');

      notifyListeners();
      return true;
    } catch (e) {
      Debug.logError('❌ Profile update error: $e');
      return false;
    }
  }

  // Actualizar foto de perfil
  Future<bool> updateProfilePhoto(String? photoPath) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Asegurar que se asigne correctamente, incluso null
      _clienteFoto = photoPath?.isNotEmpty == true ? photoPath : null;
      
      Debug.logInfo('Auth', '📷 Profile photo updated: $_clienteFoto');
      notifyListeners();
      return true;
    } catch (e) {
      Debug.logError('❌ Photo update error: $e');
      return false;
    }
  }

  // Verificar si el email ya está en uso (simulado)
  Future<bool> isEmailAvailable(String email) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Simular que el email actual siempre está disponible
    // y algunos emails ya están en uso
    final unavailableEmails = [
      'admin@boutique.com',
      'test@test.com',
      'user@example.com',
    ];
    
    return !unavailableEmails.contains(email.toLowerCase());
  }
}