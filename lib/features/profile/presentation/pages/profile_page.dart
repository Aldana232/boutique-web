import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/services/auth_service.dart';
import 'package:boutique_app/core/utils/type_utils.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    // Asegurar que hay un usuario autenticado
    _authService.ensureClienteActive();
  }

  @override
  Widget build(BuildContext context) {
    final clienteInfo = _authService.getClienteInfo();
    
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: _buildAppBar(),
      body: _buildBody(clienteInfo),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.backgroundColor,
      elevation: 0,
      leading: IconButton(
        onPressed: () {
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          } else {
            context.go('/home');
          }
        },
        icon: Icon(
          PhosphorIcons.arrowLeft(PhosphorIconsStyle.bold),
          color: AppColors.textPrimary,
        ),
      ),
      title: const Text(
        'Mi Perfil',
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          onPressed: () {
            context.push('/edit-profile');
          },
          icon: Icon(
            PhosphorIcons.pencil(PhosphorIconsStyle.bold),
            color: AppColors.primaryColor,
          ),
          tooltip: 'Editar perfil',
        ),
      ],
    );
  }

  Widget _buildBody(Map<String, dynamic> clienteInfo) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Foto de perfil
          _buildProfilePhoto(clienteInfo),
          const SizedBox(height: 24),
          
          // Información personal
          _buildPersonalInfo(clienteInfo),
          const SizedBox(height: 20),
          
          // Botón prominente de editar perfil
          _buildEditProfileButton(),
          const SizedBox(height: 32),
          
          // Configuraciones y opciones
          _buildSettingsSection(),
          const SizedBox(height: 32),
          
          // Botón cerrar sesión
          _buildLogoutButton(),
        ],
      ),
    );
  }

  Widget _buildProfilePhoto(Map<String, dynamic> clienteInfo) {
    return Column(
      children: [
        // Avatar circular con botón de edición
        Stack(
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryColor.withValues(alpha: 0.8),
                    AppColors.accentColor.withValues(alpha: 0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryColor.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: TypeUtils.isValidImageUrl(clienteInfo['foto'])
                  ? ClipOval(
                      child: Image.network(
                        TypeUtils.safeString(clienteInfo['foto']),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => _buildDefaultAvatar(clienteInfo),
                      ),
                    )
                  : _buildDefaultAvatar(clienteInfo),
            ),
            
            // Botón de editar foto
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: () {
                  context.push('/edit-profile');
                },
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    PhosphorIcons.camera(PhosphorIconsStyle.bold),
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Nombre del usuario
        Text(
          TypeUtils.safeString(clienteInfo['nombre']).isNotEmpty 
            ? TypeUtils.safeString(clienteInfo['nombre']) 
            : 'Usuario',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        
        // Email
        Text(
          TypeUtils.safeString(clienteInfo['email']).isNotEmpty 
            ? TypeUtils.safeString(clienteInfo['email']) 
            : 'usuario@email.com',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildDefaultAvatar(Map<String, dynamic> clienteInfo) {
    final nombre = TypeUtils.safeString(clienteInfo['nombre']).isNotEmpty 
      ? TypeUtils.safeString(clienteInfo['nombre']) 
      : 'Usuario';
    final iniciales = _getIniciales(nombre);
    
    return Center(
      child: Text(
        iniciales,
        style: const TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildEditProfileButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ElevatedButton.icon(
        onPressed: () {
          context.push('/edit-profile');
        },
        icon: Icon(
          PhosphorIcons.pencilSimple(PhosphorIconsStyle.bold),
          color: Colors.white,
          size: 20,
        ),
        label: const Text(
          'Editar Mi Perfil',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
          shadowColor: AppColors.primaryColor.withValues(alpha: 0.3),
        ),
      ),
    );
  }

  String _getIniciales(String nombre) {
    try {
      final palabras = nombre.trim().split(' ').where((p) => p.isNotEmpty).toList();
      if (palabras.length >= 2 && palabras[0].isNotEmpty && palabras[1].isNotEmpty) {
        return '${palabras[0][0]}${palabras[1][0]}'.toUpperCase();
      } else if (palabras.isNotEmpty && palabras[0].isNotEmpty) {
        return palabras[0].substring(0, 1).toUpperCase();
      }
    } catch (e) {
      // En caso de cualquier error, retornar 'U' como fallback
    }
    return 'U';
  }

  Widget _buildPersonalInfo(Map<String, dynamic> clienteInfo) {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Información Personal',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          
          _buildInfoRow(
            icon: PhosphorIcons.user(PhosphorIconsStyle.regular),
            label: 'Nombre completo',
            value: TypeUtils.safeString(clienteInfo['nombre']).isNotEmpty 
              ? TypeUtils.safeString(clienteInfo['nombre']) 
              : 'No especificado',
          ),
          const SizedBox(height: 16),
          
          _buildInfoRow(
            icon: PhosphorIcons.envelope(PhosphorIconsStyle.regular),
            label: 'Email',
            value: TypeUtils.safeString(clienteInfo['email']).isNotEmpty 
              ? TypeUtils.safeString(clienteInfo['email']) 
              : 'No especificado',
          ),
          const SizedBox(height: 16),
          
          _buildInfoRow(
            icon: PhosphorIcons.phone(PhosphorIconsStyle.regular),
            label: 'Teléfono',
            value: TypeUtils.safeString(clienteInfo['telefono']).isNotEmpty 
              ? TypeUtils.safeString(clienteInfo['telefono']) 
              : 'No especificado',
          ),
          const SizedBox(height: 16),
          
          _buildInfoRow(
            icon: PhosphorIcons.identificationCard(PhosphorIconsStyle.regular),
            label: 'ID de cliente',
            value: TypeUtils.safeString(clienteInfo['id']).isNotEmpty 
              ? TypeUtils.safeString(clienteInfo['id']) 
              : 'No disponible',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: AppColors.primaryColor,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsSection() {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Configuración',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          
          _buildOptionTile(
            icon: PhosphorIcons.userCircleGear(PhosphorIconsStyle.bold),
            title: 'Editar Información',
            subtitle: 'Cambiar datos personales y foto',
            onTap: () {
              context.push('/edit-profile');
            },
            isHighlighted: true,
          ),
          
          const Divider(height: 24),
          
          _buildOptionTile(
            icon: PhosphorIcons.package(PhosphorIconsStyle.regular),
            title: 'Mis Pedidos',
            subtitle: 'Ver historial de compras',
            onTap: () {
              context.push('/orders');
            },
          ),
          
          const Divider(height: 24),
          
          _buildOptionTile(
            icon: PhosphorIcons.gear(PhosphorIconsStyle.regular),
            title: 'Configuración',
            subtitle: 'Preferencias y ajustes de la app',
            onTap: () {
              context.push('/settings');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isHighlighted = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isHighlighted 
                  ? AppColors.primaryColor 
                  : AppColors.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                boxShadow: isHighlighted 
                  ? [
                      BoxShadow(
                        color: AppColors.primaryColor.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
              ),
              child: Icon(
                icon,
                color: isHighlighted ? Colors.white : AppColors.primaryColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              PhosphorIcons.caretRight(PhosphorIconsStyle.bold),
              color: AppColors.textSecondary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton.icon(
        onPressed: _showLogoutDialog,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.errorColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: Icon(
          PhosphorIcons.signOut(PhosphorIconsStyle.bold),
          color: AppColors.errorColor,
          size: 20,
        ),
        label: Text(
          'Cerrar Sesión',
          style: TextStyle(
            color: AppColors.errorColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            '¿Cerrar Sesión?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            '¿Estás seguro de que deseas cerrar sesión? Tendrás que volver a iniciar sesión para acceder a tu cuenta.',
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancelar',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: _performLogout,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.errorColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Cerrar Sesión',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _performLogout() {
    Navigator.of(context).pop(); // Cerrar dialog
    
    // Realizar logout
    _authService.logout();
    
    // Mostrar mensaje
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sesión cerrada exitosamente'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
    
    // Navegar a login o home
    try {
      context.go('/login');
    } catch (e) {
      // Si no existe la ruta de login, ir a home
      context.go('/home');
    }
  }
}