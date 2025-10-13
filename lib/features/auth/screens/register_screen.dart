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

/// Pantalla de Registro - Crear nueva cuenta
/// 
/// Funcionalidad:
/// - Formulario en 2 pasos:
///   - Paso 1: Datos básicos (nombre, email, contraseña)
///   - Paso 2: Datos fitness opcionales (objetivo, peso, altura)
/// - Validaciones completas en tiempo real
/// - Botón "Registrarse" con loading state
/// - Navegación a pantalla de login
/// - Manejo de errores (email duplicado, etc.)
/// - Integración con AuthProvider
/// 
/// Diseño:
/// - Indicador de pasos (1/2)
/// - Título "Black Gym" con efecto neón
/// - Inputs personalizados con validación
/// - Botones de navegación entre pasos
/// - Link a login
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Controllers - Paso 1
  final _formKey1 = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Controllers - Paso 2
  final _formKey2 = GlobalKey<FormState>();
  final _objetivoController = TextEditingController();
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();

  // Estado local
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;
  int _currentStep = 1; // 1 o 2

  @override
  void initState() {
    super.initState();
    AppLogger.i('RegisterScreen inicializado');
  }

  @override
  void dispose() {
    // Paso 1
    _nombreController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    // Paso 2
    _objetivoController.dispose();
    _pesoController.dispose();
    _alturaController.dispose();
    AppLogger.d('RegisterScreen disposed');
    super.dispose();
  }

  /// Valida el paso 1 y avanza al paso 2
  void _goToStep2() {
    if (!_formKey1.currentState!.validate()) {
      AppLogger.w('Formulario paso 1 inválido');
      return;
    }

    AppLogger.d('Avanzando al paso 2 (datos fitness)');
    setState(() => _currentStep = 2);
  }

  /// Regresa al paso 1
  void _goToStep1() {
    AppLogger.d('Regresando al paso 1');
    setState(() => _currentStep = 1);
  }

  /// Maneja el proceso de registro
  Future<void> _handleRegister() async {
    // El paso 2 es opcional, no requiere validación obligatoria
    // pero si hay datos, deben ser válidos
    if (_objetivoController.text.isNotEmpty || 
        _pesoController.text.isNotEmpty || 
        _alturaController.text.isNotEmpty) {
      if (!_formKey2.currentState!.validate()) {
        AppLogger.w('Datos fitness inválidos');
        return;
      }
    }

    // Ocultar teclado
    FocusScope.of(context).unfocus();

    setState(() => _isLoading = true);

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      
      final nombre = _nombreController.text.trim();
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      // Datos opcionales
      final objetivo = _objetivoController.text.trim();
      final pesoText = _pesoController.text.trim();
      final alturaText = _alturaController.text.trim();

      double? peso;
      double? altura;

      if (pesoText.isNotEmpty) {
        peso = double.tryParse(pesoText);
      }
      if (alturaText.isNotEmpty) {
        altura = double.tryParse(alturaText);
      }

      AppLogger.d('Intentando registro con email: $email');

      // Llamar al provider
      final success = await authProvider.register(
        nombre: nombre,
        email: email,
        password: password,
        objetivo: objetivo.isEmpty ? null : objetivo,
        peso: peso,
        altura: altura,
      );

      if (!mounted) return;

      if (success) {
        AppLogger.i('Registro exitoso');
        
        // Mostrar mensaje de éxito
        AppSnackbar.success(
          context,
          message: '¡Cuenta creada exitosamente! 🎉',
        );

        // Navegar a home
        context.go('/home');
      } else {
        // El provider ya manejó el error
        final errorMessage = authProvider.errorMessage ?? 'Error al registrarse';
        AppLogger.e('Registro fallido: $errorMessage');
        
        AppSnackbar.error(
          context,
          message: errorMessage,
        );
      }
    } catch (e) {
      AppLogger.e('Error inesperado en registro: $e');
      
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

  /// Navega a la pantalla de login
  void _goToLogin() {
    AppLogger.d('Navegando a pantalla de login');
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: _currentStep == 2
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                onPressed: _isLoading ? null : _goToStep1,
              )
            : null,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              _buildHeader(),

              const SizedBox(height: AppSpacing.xl),

              // Indicador de pasos
              _buildStepIndicator(),

              const SizedBox(height: AppSpacing.xl),

              // Formulario según paso actual
              if (_currentStep == 1) _buildStep1(),
              if (_currentStep == 2) _buildStep2(),

              const SizedBox(height: AppSpacing.xl),

              // Botón principal
              _buildMainButton(),

              const SizedBox(height: AppSpacing.lg),

              // Link a login (solo en paso 1)
              if (_currentStep == 1) _buildLoginLink(),
            ],
          ),
        ),
      ),
    );
  }

  /// Header con título
  Widget _buildHeader() {
    return Column(
      children: [
        // Título "Black Gym"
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

        // Título de sección
        Text(
          'Crear Cuenta',
          style: AppTextStyles.h3.copyWith(
            color: AppColors.primary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Indicador visual de pasos
  Widget _buildStepIndicator() {
    return Row(
      children: [
        Expanded(
          child: _buildStepCircle(1, _currentStep >= 1),
        ),
        Expanded(
          child: Container(
            height: 2,
            color: _currentStep >= 2 ? AppColors.primary : AppColors.surface,
          ),
        ),
        Expanded(
          child: _buildStepCircle(2, _currentStep >= 2),
        ),
      ],
    );
  }

  /// Círculo de paso individual
  Widget _buildStepCircle(int step, bool isActive) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppColors.primary : AppColors.surface,
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.5),
                  blurRadius: 15,
                ),
              ]
            : null,
      ),
      child: Center(
        child: Text(
          '$step',
          style: AppTextStyles.h4.copyWith(
            color: isActive ? AppColors.background : AppColors.textSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  /// Formulario Paso 1 - Datos básicos
  Widget _buildStep1() {
    return Form(
      key: _formKey1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Título del paso
          Text(
            'Datos Básicos',
            style: AppTextStyles.h4.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppSpacing.lg),

          // Campo Nombre
          AppTextField(
            controller: _nombreController,
            label: 'Nombre completo',
            hint: 'Tu nombre',
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.next,
            prefixIcon: Icons.person_outlined,
            validator: (value) => Validators.required(value, fieldName: 'Nombre'),
            enabled: !_isLoading,
          ),

          const SizedBox(height: AppSpacing.md),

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
            hint: 'Mínimo 6 caracteres',
            obscureText: _obscurePassword,
            textInputAction: TextInputAction.next,
            prefixIcon: Icons.lock_outlined,
            suffixIcon: _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            onSuffixIconTap: () {
              setState(() => _obscurePassword = !_obscurePassword);
            },
            validator: Validators.password,
            enabled: !_isLoading,
          ),

          const SizedBox(height: AppSpacing.md),

          // Campo Confirmar Password
          AppTextField(
            controller: _confirmPasswordController,
            label: 'Confirmar contraseña',
            hint: 'Repite tu contraseña',
            obscureText: _obscureConfirmPassword,
            textInputAction: TextInputAction.done,
            prefixIcon: Icons.lock_outlined,
            suffixIcon: _obscureConfirmPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            onSuffixIconTap: () {
              setState(() => _obscureConfirmPassword = !_obscureConfirmPassword);
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Confirma tu contraseña';
              }
              if (value != _passwordController.text) {
                return 'Las contraseñas no coinciden';
              }
              return null;
            },
            enabled: !_isLoading,
            onSubmitted: (_) => _goToStep2(),
          ),
        ],
      ),
    );
  }

  /// Formulario Paso 2 - Datos fitness (opcional)
  Widget _buildStep2() {
    return Form(
      key: _formKey2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Título del paso
          Text(
            'Datos Fitness (Opcional)',
            style: AppTextStyles.h4.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppSpacing.sm),

          // Subtítulo
          Text(
            'Ayúdanos a personalizar tu experiencia',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppSpacing.lg),

          // Campo Objetivo
          AppTextField(
            controller: _objetivoController,
            label: 'Objetivo',
            hint: 'Ej: Ganar masa muscular',
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.next,
            prefixIcon: Icons.flag_outlined,
            enabled: !_isLoading,
          ),

          const SizedBox(height: AppSpacing.md),

          // Campo Peso
          AppTextField(
            controller: _pesoController,
            label: 'Peso (kg)',
            hint: 'Ej: 75.5',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            prefixIcon: Icons.monitor_weight_outlined,
            validator: (value) {
              if (value != null && value.isNotEmpty) {
                final peso = double.tryParse(value);
                if (peso == null || peso <= 0 || peso > 300) {
                  return 'Peso inválido (1-300 kg)';
                }
              }
              return null;
            },
            enabled: !_isLoading,
          ),

          const SizedBox(height: AppSpacing.md),

          // Campo Altura
          AppTextField(
            controller: _alturaController,
            label: 'Altura (m)',
            hint: 'Ej: 1.75',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.done,
            prefixIcon: Icons.height_outlined,
            validator: (value) {
              if (value != null && value.isNotEmpty) {
                final altura = double.tryParse(value);
                if (altura == null || altura <= 0 || altura > 3) {
                  return 'Altura inválida (0.5-3 m)';
                }
              }
              return null;
            },
            enabled: !_isLoading,
            onSubmitted: (_) => _handleRegister(),
          ),

          const SizedBox(height: AppSpacing.md),

          // Nota informativa
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: AppColors.primary.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'Puedes actualizar estos datos después en tu perfil',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Botón principal según el paso actual
  Widget _buildMainButton() {
    if (_currentStep == 1) {
      // Botón "Continuar" en paso 1
      return AppButton(
        text: 'Continuar',
        onPressed: _isLoading ? null : _goToStep2,
        icon: Icons.arrow_forward,
        height: 56,
      );
    } else {
      // Botón "Registrarse" en paso 2
      return AppButton(
        text: 'Registrarse',
        onPressed: _isLoading ? null : _handleRegister,
        isLoading: _isLoading,
        height: 56,
      );
    }
  }

  /// Link para ir a login
  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '¿Ya tienes cuenta? ',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        InkWell(
          onTap: _isLoading ? null : _goToLogin,
          child: Text(
            'Inicia sesión',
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
