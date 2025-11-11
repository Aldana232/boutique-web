import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_themes.dart';
import 'core/constants/app_strings.dart';
import 'core/routes/app_router.dart';
import 'core/services/auth_service.dart';
import 'core/services/payment_service.dart';
import 'core/providers/theme_provider.dart';
import 'core/utils/debug.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configurar la barra de estado (se actualizará dinámicamente con el tema)
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ),
  );
  
  // Inicializar servicios
  _initializeServices();
  
  runApp(
    // Provider para el tema global
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const BoutiqueApp(),
    ),
  );
}

void _initializeServices() {
  Debug.log('🚀 Initializing app services...');
  
  // Inicializar AuthService primero
  final authService = AuthService();
  authService.autoLogin();
  Debug.log('   AuthService initialized - Client: ${authService.clienteNombre} (${authService.clienteId})');
  
  // Inicializar PaymentService (esto triggerea la creación de datos de muestra)
  final paymentService = PaymentService();
  Debug.log('   PaymentService initialized with ${paymentService.totalVentas} orders');
  
  Debug.log('✅ All services initialized');
}

class BoutiqueApp extends StatelessWidget {
  const BoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        // Actualizar la barra de estado según el tema
        _updateSystemUIOverlay(themeProvider.isDarkMode);
        
        return MaterialApp.router(
          title: AppStrings.appName,
          debugShowCheckedModeBanner: false,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeProvider.themeMode,
          routerConfig: AppRouter.router,
        );
      },
    );
  }

  /// Actualiza los colores de la barra de estado según el tema
  void _updateSystemUIOverlay(bool isDarkMode) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDarkMode ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        systemNavigationBarIconBrightness: isDarkMode ? Brightness.light : Brightness.dark,
      ),
    );
  }
}


