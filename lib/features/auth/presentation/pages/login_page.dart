import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_strings.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';
import 'package:boutique_app/core/routes/app_routes.dart';
import 'package:boutique_app/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:boutique_app/features/auth/presentation/widgets/custom_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
  }

  void _startAnimations() {
    _fadeController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      _slideController.forward();
    });
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.emailRequired;
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return AppStrings.emailInvalid;
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordRequired;
    }
    if (value.length < 6) {
      return AppStrings.passwordTooShort;
    }
    return null;
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simular llamada a API
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false;
      });

      // TODO: Implementar lógica de login real con backend
      // Simulación: Verificar datos de ejemplo
      String simulatedEmail = "test@boutique.com";
      String simulatedPassword = "123456";
      
      if (_emailController.text == simulatedEmail && _passwordController.text == simulatedPassword) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('¡Bienvenido! Login exitoso'),
              backgroundColor: AppColors.successColor,
              behavior: SnackBarBehavior.floating,
            ),
          );
          
          // Navegar al Home
          context.go(AppRoutes.home);
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Datos de prueba:\nEmail: test@boutique.com\nPassword: 123456'),
              backgroundColor: AppColors.infoColor,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 4),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSizes.paddingL),
          child: Column(
            children: [
              SizedBox(height: AppSizes.spaceXL),
              
              // Header con animación
              FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    children: [
                      // Icono de la app
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryColor.withValues(alpha: 0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Icon(
                          PhosphorIcons.storefront(PhosphorIconsStyle.fill),
                          size: 40,
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                      
                      SizedBox(height: AppSizes.spaceL),
                      
                      // Título
                      Text(
                        AppStrings.welcomeBack,
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      
                      SizedBox(height: AppSizes.spaceS),
                      
                      // Subtítulo
                      Text(
                        AppStrings.loginSubtitle,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: AppSizes.spaceXXL),
              
              // Formulario con animación
              FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Campo de email
                        CustomTextField(
                          label: AppStrings.email,
                          hint: AppStrings.emailHint,
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: _validateEmail,
                          prefixIcon: Icon(
                            PhosphorIcons.envelope(PhosphorIconsStyle.regular),
                            color: AppColors.textSecondary,
                            size: AppSizes.iconM,
                          ),
                        ),
                        
                        SizedBox(height: AppSizes.spaceL),
                        
                        // Campo de contraseña
                        CustomTextField(
                          label: AppStrings.password,
                          hint: AppStrings.passwordHint,
                          controller: _passwordController,
                          isPassword: true,
                          validator: _validatePassword,
                          prefixIcon: Icon(
                            PhosphorIcons.lock(PhosphorIconsStyle.regular),
                            color: AppColors.textSecondary,
                            size: AppSizes.iconM,
                          ),
                        ),
                        
                        SizedBox(height: AppSizes.spaceM),
                        
                        // ¿Olvidaste tu contraseña?
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              // TODO: Navegar a pantalla de recuperar contraseña
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Función próximamente disponible'),
                                  backgroundColor: AppColors.infoColor,
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: Text(
                              AppStrings.forgotPassword,
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        
                        SizedBox(height: AppSizes.spaceL),
                        
                        // Botón de login
                        CustomButton(
                          text: AppStrings.signIn,
                          onPressed: _handleLogin,
                          isLoading: _isLoading,
                          icon: Icon(
                            PhosphorIcons.signIn(PhosphorIconsStyle.bold),
                            size: AppSizes.iconM,
                          ),
                        ),
                        
                        SizedBox(height: AppSizes.spaceXL),
                        
                        // Divider
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: AppColors.dividerColor,
                                thickness: 1,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingM),
                              child: Text(
                                'o',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                color: AppColors.dividerColor,
                                thickness: 1,
                              ),
                            ),
                          ],
                        ),
                        
                        SizedBox(height: AppSizes.spaceL),
                        
                        // Botón de registro
                        CustomButton(
                          text: AppStrings.signUp,
                          onPressed: () {
                            context.push(AppRoutes.register);
                          },
                          isOutlined: true,
                          icon: Icon(
                            PhosphorIcons.userPlus(PhosphorIconsStyle.bold),
                            size: AppSizes.iconM,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              SizedBox(height: AppSizes.spaceL),
              
              // Footer
              FadeTransition(
                opacity: _fadeAnimation,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.dontHaveAccount,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        context.push(AppRoutes.register);
                      },
                      child: Text(
                        AppStrings.register,
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }
}