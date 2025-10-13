import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../../config/theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/utils/logger.dart';
import '../../../core/utils/validators.dart';
import '../../../core/utils/snackbar.dart';
import '../providers/auth_provider.dart';

/// Pantalla de Login - Inicio de Sesión
/// 
/// Funcionalidad:
/// - Formulario con email y password
/// - Validaciones en tiempo real
/// - Botón "Iniciar Sesión" con loading state
/// - Navegación a pantalla de registro
/// - Manejo de errores con snackbar
/// - Integración con AuthProvider
/// 
/// Diseño:
/// - Logo/Título "Black Gym" con efecto neón
/// - Inputs personalizados con validación
/// - Botón verde neón
/// - Link a registro
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controllers
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Estado local
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    AppLogger.i('LoginScreen inicializado');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    AppLogger.d('LoginScreen disposed');
    super.dispose();
  }

  /// Maneja el proceso de login
  Future<void> _handleLogin() async {
    // Validar formulario
    if (!_formKey.currentState!.validate()) {
      AppLogger.w('Formulario de login inválido');
      return;
    }

    // Ocultar teclado
    FocusScope.of(context).unfocus();

    setState(() => _isLoading = true);

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      AppLogger.d('Intentando login con email: $email');

      // Llamar al provider
      final success = await authProvider.login(
        email: email,
        password: password,
      );

      if (!mounted) return;

      if (success) {
        AppLogger.i('Login exitoso');
        
        // Mostrar mensaje de éxito
        AppSnackbar.success(
          context,
          message: '¡Bienvenido de nuevo! 💪',
        );

        // Navegar a home
        context.go('/home');
      } else {
        // El provider ya manejó el error, solo mostramos snackbar
        final errorMessage = authProvider.errorMessage ?? 'Error al iniciar sesión';
        AppLogger.e('Login fallido: $errorMessage');
        
        AppSnackbar.error(
          context,
          message: errorMessage,
        );
      }
    } catch (e) {
      AppLogger.e('Error inesperado en login: $e');
      
      if (mounted) {
        AppSnackbar.error(
          context,
          message: 'Error inesperado. Intenta de nuevo.',
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  /// Navega a la pantalla de registro
  void _goToRegister() {
    AppLogger.d('Navegando a pantalla de registro');
    context.push('/register');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppSpacing.xxl),

                // Logo/Título
                _buildHeader(),

                const SizedBox(height: AppSpacing.xxl),

                // Formulario
                _buildForm(),

                const SizedBox(height: AppSpacing.xl),

                // Botón de login
                _buildLoginButton(),

                const SizedBox(height: AppSpacing.lg),

                // Link a registro
                _buildRegisterLink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Header con título y subtítulo
  Widget _buildHeader() {
    return Column(
      children: [
        // Título "Black Gym" con efecto neón
        Text(
          'Black Gym',
          style: AppTextStyles.h1.copyWith(
            fontSize: 42,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
            shadows: [
              Shadow(
                color: AppColors.primary.withOpacity(0.8),
                blurRadius: 20,
              ),
              Shadow(
                color: AppColors.primary.withOpacity(0.5),
                blurRadius: 40,
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppSpacing.sm),

        // Subtítulo
        Text(
          'Tu gimnasio, tu progreso',
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.textSecondary,
            letterSpacing: 0.5,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppSpacing.md),

        // Título de sección
        Text(
          'Iniciar Sesión',
          style: AppTextStyles.h3.copyWith(
            color: AppColors.primary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Formulario con campos de email y password
  Widget _buildForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Campo Email
        AppTextField(
          controller: _emailController,
          label: 'Email',
          hint: 'tu@email.com',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          prefixIcon: Icons.email_outlined,
          validator: Validators.email,
          enabled: !_isLoading,
        ),

        const SizedBox(height: AppSpacing.md),

        // Campo Password
        AppTextField(
          controller: _passwordController,
          label: 'Contraseña',
          hint: 'Tu contraseña',
          obscureText: _obscurePassword,
          textInputAction: TextInputAction.done,
          prefixIcon: Icons.lock_outlined,
          suffixIcon: _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          onSuffixIconTap: () {
            setState(() => _obscurePassword = !_obscurePassword);
          },
          validator: (value) => Validators.required(value),
          enabled: !_isLoading,
          onSubmitted: (_) => _handleLogin(),
        ),
      ],
    );
  }

  /// Botón de iniciar sesión
  Widget _buildLoginButton() {
    return AppButton(
      text: 'Iniciar Sesión',
      onPressed: _isLoading ? null : _handleLogin,
      isLoading: _isLoading,
      height: 56,
    );
  }

  /// Link para ir a registro
  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '¿No tienes cuenta? ',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        InkWell(
          onTap: _isLoading ? null : _goToRegister,
          child: Text(
            'Regístrate',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
