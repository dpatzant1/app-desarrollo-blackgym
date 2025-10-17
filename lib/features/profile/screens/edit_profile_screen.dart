import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/theme.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/utils/snackbar.dart';
import '../providers/profile_provider.dart';

/// ✏️ Pantalla de Editar Perfil
///
/// Permite al usuario editar su información personal básica:
/// - Nombre
/// - Email
///
/// Incluye validaciones en tiempo real y actualización en backend.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();

  bool _isLoading = false;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  void _cargarDatos() {
    final provider = context.read<ProfileProvider>();
    final user = provider.user;

    if (user != null) {
      _nombreController.text = user.nombre;
      _emailController.text = user.email;
    }

    // Detectar cambios
    _nombreController.addListener(_detectChanges);
    _emailController.addListener(_detectChanges);
  }

  void _detectChanges() {
    final provider = context.read<ProfileProvider>();
    final user = provider.user;

    if (user == null) return;

    final hasChanges =
        _nombreController.text.trim() != user.nombre ||
        _emailController.text.trim().toLowerCase() != user.email.toLowerCase();

    if (hasChanges != _hasChanges) {
      setState(() {
        _hasChanges = hasChanges;
      });
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: 'Editar Perfil'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título
              Text(
                'Información Personal',
                style: AppTextStyles.h3.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                'Actualiza tu nombre y correo electrónico',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 32),

              // Campo Nombre
              AppTextField(
                controller: _nombreController,
                label: 'Nombre completo',
                hint: 'Ej: Juan Pérez',
                prefixIcon: Icons.person,
                textInputAction: TextInputAction.next,
                enabled: !_isLoading,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'El nombre es obligatorio';
                  }
                  if (value.trim().length < 3) {
                    return 'El nombre debe tener al menos 3 caracteres';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Campo Email
              AppTextField(
                controller: _emailController,
                label: 'Correo electrónico',
                hint: 'ejemplo@correo.com',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                enabled: !_isLoading,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'El email es obligatorio';
                  }
                  final emailRegex = RegExp(
                    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                  );
                  if (!emailRegex.hasMatch(value.trim())) {
                    return 'Email inválido';
                  }
                  return null;
                },
                onSubmitted: (_) => _handleSave(),
              ),

              const SizedBox(height: 32),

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
                        'Los cambios se guardarán inmediatamente al presionar el botón',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Botón Guardar
              AppButton(
                text: 'Guardar Cambios',
                onPressed: _hasChanges && !_isLoading ? _handleSave : null,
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

  /// Manejar guardado
  Future<void> _handleSave() async {
    // Validar formulario
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Obtener valores
    final nombre = _nombreController.text.trim();
    final email = _emailController.text.trim().toLowerCase();

    setState(() {
      _isLoading = true;
    });

    try {
      final provider = context.read<ProfileProvider>();

      // Actualizar perfil
      final success = await provider.actualizarPerfil(
        nombre: nombre,
        email: email,
      );

      if (!mounted) return;

      if (success) {
        AppSnackbar.success(
          context,
          message: 'Perfil actualizado correctamente',
        );

        // Esperar un momento para que el usuario vea el mensaje
        await Future.delayed(const Duration(milliseconds: 500));

        if (!mounted) return;

        // Volver a la pantalla anterior
        Navigator.of(context).pop();
      } else {
        // El provider ya tiene el error en errorMessage
        AppSnackbar.error(
          context,
          message: provider.errorMessage ?? 'Error al actualizar perfil',
        );
      }
    } catch (e) {
      if (!mounted) return;

      AppSnackbar.error(
        context,
        message: 'Error inesperado al actualizar perfil',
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
