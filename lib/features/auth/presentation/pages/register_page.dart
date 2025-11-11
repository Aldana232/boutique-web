import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_strings.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';
import 'package:boutique_app/core/routes/app_routes.dart';
import 'package:boutique_app/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:boutique_app/features/auth/presentation/widgets/custom_button.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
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

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.nameRequired;
    }
    return null;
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

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.phoneRequired;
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

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordRequired;
    }
    if (value != _passwordController.text) {
      return AppStrings.passwordsDontMatch;
    }
    return null;
  }

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simular llamada a API
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false;
      });

      // TODO: Implementar lógica de registro real con backend
      // Simulación de registro exitoso
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('¡Cuenta creada exitosamente! Bienvenido a Boutique App'),
            backgroundColor: AppColors.successColor,
            behavior: SnackBarBehavior.floating,
          ),
        );
        
        // Navegar al Home después del registro
        Future.delayed(Duration(seconds: 1), () {
          if (mounted) {
            context.go(AppRoutes.home);
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            PhosphorIcons.arrowLeft(PhosphorIconsStyle.regular),
            color: AppColors.textPrimary,
          ),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSizes.paddingL),
          child: Column(
            children: [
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
                          PhosphorIcons.userPlus(PhosphorIconsStyle.fill),
                          size: 40,
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                      
                      SizedBox(height: AppSizes.spaceL),
                      
                      // Título
                      Text(
                        AppStrings.createAccount,
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      
                      SizedBox(height: AppSizes.spaceS),
                      
                      // Subtítulo
                      Text(
                        AppStrings.registerSubtitle,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: AppSizes.spaceXL),
              
              // Formulario con animación
              FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Campo de nombre
                        CustomTextField(
                          label: AppStrings.fullName,
                          hint: AppStrings.fullNameHint,
                          controller: _nameController,
                          keyboardType: TextInputType.name,
                          validator: _validateName,
                          prefixIcon: Icon(
                            PhosphorIcons.user(PhosphorIconsStyle.regular),
                            color: AppColors.textSecondary,
                            size: AppSizes.iconM,
                          ),
                        ),
                        
                        SizedBox(height: AppSizes.spaceL),
                        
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
                        
                        // Campo de teléfono
                        CustomTextField(
                          label: AppStrings.phone,
                          hint: AppStrings.phoneHint,
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          validator: _validatePhone,
                          prefixIcon: Icon(
                            PhosphorIcons.phone(PhosphorIconsStyle.regular),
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
                        
                        SizedBox(height: AppSizes.spaceL),
                        
                        // Campo de confirmar contraseña
                        CustomTextField(
                          label: AppStrings.confirmPassword,
                          hint: AppStrings.passwordHint,
                          controller: _confirmPasswordController,
                          isPassword: true,
                          validator: _validateConfirmPassword,
                          prefixIcon: Icon(
                            PhosphorIcons.lockKey(PhosphorIconsStyle.regular),
                            color: AppColors.textSecondary,
                            size: AppSizes.iconM,
                          ),
                        ),
                        
                        SizedBox(height: AppSizes.spaceXL),
                        
                        // Botón de registro
                        CustomButton(
                          text: AppStrings.createAccount,
                          onPressed: _handleRegister,
                          isLoading: _isLoading,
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
                      AppStrings.alreadyHaveAccount,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        context.pop();
                      },
                      child: Text(
                        AppStrings.login,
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
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }
}