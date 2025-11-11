import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/type_utils.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../core/providers/theme_provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final AuthService _authService = AuthService();
  bool _isNotificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() {
    // Cargar configuraciones guardadas (solo notificaciones por ahora)
    setState(() {
      _isNotificationsEnabled = true;
    });
  }

  /// Alterna el tema usando el ThemeProvider
  Future<void> _toggleTheme(bool value, ThemeProvider themeProvider) async {
    await themeProvider.toggleTheme(isDark: value);
    _showSnackBar(value ? 'Tema oscuro activado 🌙' : 'Tema claro activado ☀️');
  }

  void _toggleNotifications(bool value) {
    setState(() {
      _isNotificationsEnabled = value;
    });
    _showSnackBar(_isNotificationsEnabled ? 'Notificaciones activadas' : 'Notificaciones desactivadas');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openPrivacyPolicy() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Política de Privacidad'),
          content: const SingleChildScrollView(
            child: Text(
              'Boutique App se compromete a proteger tu privacidad.\n\n'
              '• Recopilamos únicamente la información necesaria para brindarte el mejor servicio.\n'
              '• Tus datos personales están protegidos y no se comparten con terceros.\n'
              '• Utilizamos medidas de seguridad avanzadas para proteger tu información.\n'
              '• Puedes solicitar la eliminación de tus datos en cualquier momento.\n\n'
              'Para más información, contáctanos a través del soporte.',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Entendido'),
            ),
          ],
        );
      },
    );
  }

  void _openTermsOfService() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Términos de Servicio'),
          content: const SingleChildScrollView(
            child: Text(
              'Al usar Boutique App, aceptas los siguientes términos:\n\n'
              '• El uso de la aplicación es bajo tu responsabilidad.\n'
              '• Los precios y disponibilidad pueden cambiar sin previo aviso.\n'
              '• Las compras están sujetas a nuestras políticas de envío y devolución.\n'
              '• Nos reservamos el derecho de modificar estos términos.\n'
              '• El uso indebido de la aplicación puede resultar en la suspensión de la cuenta.\n\n'
              'Para dudas específicas, contacta nuestro soporte.',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Aceptar'),
            ),
          ],
        );
      },
    );
  }

  void _openSupport() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(PhosphorIcons.headset(), color: Colors.blue),
              const SizedBox(width: 8),
              const Text('Soporte y Ayuda'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '¿Necesitas ayuda? Estamos aquí para ti:',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(PhosphorIcons.envelope(), size: 20, color: Colors.grey),
                  const SizedBox(width: 8),
                  const Text('soporte@boutiqueapp.com'),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(PhosphorIcons.phone(), size: 20, color: Colors.grey),
                  const SizedBox(width: 8),
                  const Text('+1 (555) 123-4567'),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(PhosphorIcons.chatCircle(), size: 20, color: Colors.grey),
                  const SizedBox(width: 8),
                  const Text('Chat en vivo: 9:00 AM - 6:00 PM'),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Tiempo de respuesta promedio: 2-4 horas',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cerrar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // TODO: Abrir chat o formulario de contacto
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Función de chat próximamente disponible'),
                    backgroundColor: Colors.blue,
                  ),
                );
              },
              child: const Text('Iniciar Chat'),
            ),
          ],
        );
      },
    );
  }

  void _showAboutApp() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(PhosphorIcons.info(), color: Colors.purple),
              const SizedBox(width: 8),
              const Text('Acerca de Boutique App'),
            ],
          ),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Boutique App',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'Versión 1.0.0',
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(height: 16),
              Text(
                'Tu tienda de moda favorita, ahora en tu bolsillo. '
                'Descubre las últimas tendencias, compra con confianza '
                'y disfruta de una experiencia de compra excepcional.',
              ),
              SizedBox(height: 16),
              Text(
                '© 2025 Boutique App. Todos los derechos reservados.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Cerrar Sesión'),
          content: const Text('¿Estás seguro de que deseas cerrar sesión?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                Navigator.of(context).pop();
                _authService.logout();
                context.go('/login');
              },
              child: const Text('Cerrar Sesión', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final clienteInfo = _authService.getClienteInfo();
    
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Configuración',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: Icon(PhosphorIcons.arrowLeft()),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header con información del usuario
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.blue[100],
                    child: TypeUtils.isValidImageUrl(clienteInfo['foto'])
                        ? ClipOval(
                            child: Image.network(
                              TypeUtils.safeString(clienteInfo['foto']),
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  PhosphorIcons.user(),
                                  size: 30,
                                  color: Colors.blue[300],
                                );
                              },
                            ),
                          )
                        : Icon(
                            PhosphorIcons.user(),
                            size: 30,
                            color: Colors.blue[300],
                          ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          TypeUtils.safeString(clienteInfo['nombre']).isNotEmpty
                              ? TypeUtils.safeString(clienteInfo['nombre'])
                              : 'Usuario',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          TypeUtils.safeString(clienteInfo['email']).isNotEmpty
                              ? TypeUtils.safeString(clienteInfo['email'])
                              : 'email@ejemplo.com',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Sección: Preferencias
            const Text(
              'Preferencias',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            
            _buildSettingsCard([
              Consumer<ThemeProvider>(
                builder: (context, themeProvider, child) {
                  return _buildSettingsTile(
                    icon: PhosphorIcons.moon(),
                    title: 'Tema oscuro',
                    subtitle: themeProvider.isDarkMode 
                        ? 'Modo oscuro activado 🌙' 
                        : 'Modo claro activado ☀️',
                    trailing: Switch(
                      value: themeProvider.isDarkMode,
                      onChanged: (value) => _toggleTheme(value, themeProvider),
                      activeThumbColor: Colors.blue,
                    ),
                  );
                },
              ),
              const Divider(height: 1),
              _buildSettingsTile(
                icon: PhosphorIcons.bell(),
                title: 'Notificaciones',
                subtitle: 'Recibe alertas de ofertas y pedidos',
                trailing: Switch(
                  value: _isNotificationsEnabled,
                  onChanged: _toggleNotifications,
                  activeThumbColor: Colors.blue,
                ),
              ),
            ]),
            
            const SizedBox(height: 24),
            
            // Sección: Soporte
            const Text(
              'Soporte y Ayuda',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            
            _buildSettingsCard([
              _buildSettingsTile(
                icon: PhosphorIcons.headset(),
                title: 'Soporte técnico',
                subtitle: 'Contacta con nuestro equipo de ayuda',
                onTap: _openSupport,
              ),
              const Divider(height: 1),
              _buildSettingsTile(
                icon: PhosphorIcons.chatCircle(),
                title: 'Chat de ayuda',
                subtitle: 'Chatea en vivo con un asesor',
                onTap: _openSupport,
              ),
            ]),
            
            const SizedBox(height: 24),
            
            // Sección: Legal
            const Text(
              'Información Legal',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            
            _buildSettingsCard([
              _buildSettingsTile(
                icon: PhosphorIcons.shield(),
                title: 'Política de privacidad',
                subtitle: 'Cómo protegemos tu información',
                onTap: _openPrivacyPolicy,
              ),
              const Divider(height: 1),
              _buildSettingsTile(
                icon: PhosphorIcons.fileText(),
                title: 'Términos de servicio',
                subtitle: 'Condiciones de uso de la app',
                onTap: _openTermsOfService,
              ),
              const Divider(height: 1),
              _buildSettingsTile(
                icon: PhosphorIcons.info(),
                title: 'Acerca de la app',
                subtitle: 'Versión e información general',
                onTap: _showAboutApp,
              ),
            ]),
            
            const SizedBox(height: 24),
            
            // Sección: Cuenta
            const Text(
              'Cuenta',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            
            _buildSettingsCard([
              _buildSettingsTile(
                icon: PhosphorIcons.signOut(),
                title: 'Cerrar sesión',
                subtitle: 'Salir de tu cuenta actual',
                onTap: _logout,
                isDestructive: true,
              ),
            ]),
            
            const SizedBox(height: 40),
            
            // Footer
            Center(
              child: Column(
                children: [
                  Text(
                    'Boutique App',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Versión 1.0.0',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDestructive
              ? Colors.red[50]
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: isDestructive
              ? Colors.red[600]
              : Colors.grey[600],
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: isDestructive ? Colors.red[600] : Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      trailing: trailing ?? Icon(
        PhosphorIcons.caretRight(),
        size: 16,
        color: Colors.grey[400],
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }
}