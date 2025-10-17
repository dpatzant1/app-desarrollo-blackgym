import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/theme.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/utils/snackbar.dart';
import '../providers/profile_provider.dart';

/// 🔐 Pantalla de Cambiar Contraseña
///
/// Permite al usuario cambiar su contraseña de forma segura.
/// Requiere:
/// - Contraseña actual (verificación)
/// - Nueva contraseña (mínimo 6 caracteres)
/// - Confirmación de nueva contraseña (debe coincidir)
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  bool _obscureCurrentPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: 'Cambiar Contraseña'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título
              Text(
                'Seguridad de la Cuenta',
                style: AppTextStyles.h3.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                'Actualiza tu contraseña para mantener tu cuenta segura',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 32),

              // Campo Contraseña Actual
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  AppTextField(
                    controller: _currentPasswordController,
                    label: 'Contraseña Actual',
                    hint: 'Ingresa tu contraseña actual',
                    prefixIcon: Icons.lock_outline,
                    obscureText: _obscureCurrentPassword,
                    textInputAction: TextInputAction.next,
                    enabled: !_isLoading,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'La contraseña actual es requerida';
                      }
                      return null;
                    },
                  ),
                  Positioned(
                    right: 4,
                    child: IconButton(
                      icon: Icon(
                        _obscureCurrentPassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.textSecondary,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureCurrentPassword = !_obscureCurrentPassword;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Divisor
              Container(
                height: 1,
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      AppColors.border.withValues(alpha: 0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Campo Nueva Contraseña
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  AppTextField(
                    controller: _newPasswordController,
                    label: 'Nueva Contraseña',
                    hint: 'Mínimo 6 caracteres',
                    prefixIcon: Icons.lock,
                    obscureText: _obscureNewPassword,
                    textInputAction: TextInputAction.next,
                    enabled: !_isLoading,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'La nueva contraseña es requerida';
                      }
                      if (value.length < 6) {
                        return 'La contraseña debe tener al menos 6 caracteres';
                      }
                      if (value == _currentPasswordController.text) {
                        return 'La nueva contraseña debe ser diferente a la actual';
                      }
                      return null;
                    },
                    onChanged: (_) {
                      // Revalidar confirmación si ya tiene texto
                      if (_confirmPasswordController.text.isNotEmpty) {
                        _formKey.currentState?.validate();
                      }
                    },
                  ),
                  Positioned(
                    right: 4,
                    child: IconButton(
                      icon: Icon(
                        _obscureNewPassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.textSecondary,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureNewPassword = !_obscureNewPassword;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Campo Confirmar Nueva Contraseña
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  AppTextField(
                    controller: _confirmPasswordController,
                    label: 'Confirmar Nueva Contraseña',
                    hint: 'Repite la nueva contraseña',
                    prefixIcon: Icons.lock_clock,
                    obscureText: _obscureConfirmPassword,
                    textInputAction: TextInputAction.done,
                    enabled: !_isLoading,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Confirma tu nueva contraseña';
                      }
                      if (value != _newPasswordController.text) {
                        return 'Las contraseñas no coinciden';
                      }
                      return null;
                    },
                    onSubmitted: (_) => _handleChangePassword(),
                  ),
                  Positioned(
                    right: 4,
                    child: IconButton(
                      icon: Icon(
                        _obscureConfirmPassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.textSecondary,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Indicadores de Seguridad
              _buildSecurityIndicators(),

              const SizedBox(height: 24),

              // Nota informativa
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppColors.primary,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Por seguridad, cerrarás sesión después de cambiar tu contraseña',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Botón Cambiar Contraseña
              AppButton(
                text: 'Cambiar Contraseña',
                onPressed: !_isLoading ? _handleChangePassword : null,
                isLoading: _isLoading,
                isFullWidth: true,
              ),

              const SizedBox(height: 16),

              // Botón Cancelar
              AppButton(
                text: 'Cancelar',
                onPressed: !_isLoading
                    ? () => Navigator.of(context).pop()
                    : null,
                isOutlined: true,
                isFullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Construir indicadores de seguridad de la contraseña
  Widget _buildSecurityIndicators() {
    final newPassword = _newPasswordController.text;
    final hasMinLength = newPassword.length >= 6;
    final hasNumber = newPassword.contains(RegExp(r'[0-9]'));
    final hasUpperCase = newPassword.contains(RegExp(r'[A-Z]'));
    final hasLowerCase = newPassword.contains(RegExp(r'[a-z]'));
    final hasSpecialChar = newPassword.contains(
      RegExp(r'[!@#$%^&*(),.?":{}|<>]'),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Requisitos de seguridad:',
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        _buildSecurityItem(
          'Al menos 6 caracteres',
          hasMinLength,
          isRequired: true,
        ),
        _buildSecurityItem('Contiene números', hasNumber, isRequired: false),
        _buildSecurityItem(
          'Contiene mayúsculas',
          hasUpperCase,
          isRequired: false,
        ),
        _buildSecurityItem(
          'Contiene minúsculas',
          hasLowerCase,
          isRequired: false,
        ),
        _buildSecurityItem(
          'Contiene caracteres especiales',
          hasSpecialChar,
          isRequired: false,
        ),
      ],
    );
  }

  /// Construir item de requisito de seguridad
  Widget _buildSecurityItem(
    String text,
    bool isMet, {
    required bool isRequired,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            isMet ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 18,
            color: isMet
                ? AppColors.primary
                : AppColors.textSecondary.withValues(alpha: 0.5),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.bodySmall.copyWith(
                color: isMet ? Colors.white : AppColors.textSecondary,
                fontWeight: isRequired ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
          if (isRequired)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.red.withValues(alpha: 0.5)),
              ),
              child: Text(
                'REQUERIDO',
                style: AppTextStyles.bodySmall.copyWith(
                  color: Colors.red,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Manejar cambio de contraseña
  Future<void> _handleChangePassword() async {
    // Validar formulario
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Obtener valores
    final currentPassword = _currentPasswordController.text.trim();
    final newPassword = _newPasswordController.text.trim();

    setState(() {
      _isLoading = true;
    });

    try {
      final provider = context.read<ProfileProvider>();

      // Cambiar contraseña
      final success = await provider.cambiarPassword(
        passwordActual: currentPassword,
        passwordNueva: newPassword,
      );

      if (!mounted) return;

      if (success) {
        AppSnackbar.success(
          context,
          message: 'Contraseña cambiada correctamente',
        );

        // Esperar un momento para que el usuario vea el mensaje
        await Future.delayed(const Duration(milliseconds: 500));

        if (!mounted) return;

        // Volver a la pantalla anterior
        Navigator.of(context).pop();

        // Nota: El cierre de sesión se maneja en el ProfileProvider
        // después del cambio exitoso de contraseña
      } else {
        // El provider ya tiene el error en errorMessage
        AppSnackbar.error(
          context,
          message: provider.errorMessage ?? 'Error al cambiar contraseña',
        );
      }
    } catch (e) {
      if (!mounted) return;

      AppSnackbar.error(
        context,
        message: 'Error inesperado al cambiar contraseña',
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
