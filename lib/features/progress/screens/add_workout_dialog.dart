import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../config/theme.dart';
import '../../../core/utils/snackbar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../providers/workouts_provider.dart';

/// Dialog para registrar un nuevo entrenamiento
///
/// Permite al usuario registrar:
/// - Nombre de la rutina (opcional, si tiene rutinas guardadas)
/// - Duración del entrenamiento (minutos)
/// - Calorías quemadas (opcional)
/// - Intensidad (baja, media, alta)
/// - Notas/ejercicios realizados
/// - Fecha del entrenamiento (por defecto hoy)
/// - Estado de completado (checkbox)
class AddWorkoutDialog extends StatefulWidget {
  const AddWorkoutDialog({super.key});

  @override
  State<AddWorkoutDialog> createState() => _AddWorkoutDialogState();
}

class _AddWorkoutDialogState extends State<AddWorkoutDialog> {
  final _formKey = GlobalKey<FormState>();

  // Controllers para campos
  final _rutinaNombreController = TextEditingController();
  final _duracionController = TextEditingController();
  final _caloriasController = TextEditingController();
  final _notasController = TextEditingController();

  // Fecha seleccionada (por defecto hoy)
  DateTime _fechaSeleccionada = DateTime.now();

  // Intensidad seleccionada (por defecto media)
  String _intensidadSeleccionada = 'media';

  // Estado de completado
  bool _completado = true;

  // Estado de carga
  bool _isLoading = false;

  @override
  void dispose() {
    _rutinaNombreController.dispose();
    _duracionController.dispose();
    _caloriasController.dispose();
    _notasController.dispose();
    super.dispose();
  }

  /// Muestra el selector de fecha
  Future<void> _seleccionarFecha() async {
    final fechaActual = DateTime.now();
    final primerFecha = fechaActual.subtract(
      const Duration(days: 365),
    ); // 1 año atrás

    final fecha = await showDatePicker(
      context: context,
      initialDate: _fechaSeleccionada,
      firstDate: primerFecha,
      lastDate: fechaActual,
      locale: const Locale('es', 'ES'),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppColors.primary,
              onPrimary: AppColors.textPrimary,
              surface: AppColors.surface,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (fecha != null) {
      setState(() {
        _fechaSeleccionada = fecha;
      });
    }
  }

  /// Guarda el entrenamiento
  Future<void> _guardarEntrenamiento() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final workoutsProvider = context.read<WorkoutsProvider>();

      // Preparar parámetros
      final duracionMinutos = int.parse(_duracionController.text);
      final notas = _notasController.text.isNotEmpty
          ? _notasController.text
          : null;

      // Registrar entrenamiento (usando parámetros nombrados del provider)
      final exito = await workoutsProvider.registrarEntrenamiento(
        duracionMinutos: duracionMinutos,
        notas: notas,
        completado: _completado,
      );

      if (mounted) {
        if (exito) {
          // Cerrar dialog
          Navigator.of(context).pop();

          // Mostrar mensaje de éxito
          AppSnackbar.success(
            context,
            message: 'Entrenamiento registrado exitosamente',
          );
        } else {
          AppSnackbar.error(
            context,
            message: 'Error al registrar el entrenamiento',
          );
        }
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.error(
          context,
          message: 'Error al registrar entrenamiento: $e',
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  /// Widget para selector de intensidad
  Widget _buildIntensidadSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Intensidad *',
          style: AppTextStyles.label.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppSpacing.xs),
        Row(
          children: [
            Expanded(
              child: _buildIntensidadChip(
                'Baja',
                'baja',
                Icons.battery_2_bar,
                AppColors.success.withOpacity(0.7),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _buildIntensidadChip(
                'Media',
                'media',
                Icons.battery_4_bar,
                AppColors.warning,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _buildIntensidadChip(
                'Alta',
                'alta',
                Icons.battery_full,
                AppColors.error,
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Widget para chip de intensidad individual
  Widget _buildIntensidadChip(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    final isSelected = _intensidadSeleccionada == value;

    return InkWell(
      onTap: () {
        setState(() {
          _intensidadSeleccionada = value;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
          horizontal: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? color : AppColors.textSecondary,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.caption.copyWith(
                color: isSelected ? color : AppColors.textSecondary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.primary.withOpacity(0.3), width: 1),
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Icon(
                      Icons.fitness_center,
                      color: AppColors.primary,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Registrar Entrenamiento',
                        style: AppTextStyles.h2.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close, color: AppColors.textSecondary),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Selector de fecha
                InkWell(
                  onTap: _seleccionarFecha,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          color: AppColors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Fecha: ${_fechaSeleccionada.day}/${_fechaSeleccionada.month}/${_fechaSeleccionada.year}',
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Nombre de la rutina (opcional)
                AppTextField(
                  controller: _rutinaNombreController,
                  label: 'Nombre de la rutina (opcional)',
                  hint: 'Ej: Rutina de pecho y tríceps',
                  prefixIcon: Icons.list_alt,
                ),

                const SizedBox(height: 16),

                // Duración (obligatorio)
                AppTextField(
                  controller: _duracionController,
                  label: 'Duración (minutos) *',
                  hint: 'Ej: 45',
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.timer,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'La duración es obligatoria';
                    }
                    final duracion = int.tryParse(value);
                    if (duracion == null) {
                      return 'Ingrese un número válido';
                    }
                    if (duracion < 1 || duracion > 600) {
                      return 'Duración debe estar entre 1 y 600 minutos';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Calorías quemadas (opcional)
                AppTextField(
                  controller: _caloriasController,
                  label: 'Calorías quemadas (opcional)',
                  hint: 'Ej: 350',
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.local_fire_department,
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final calorias = int.tryParse(value);
                      if (calorias == null) {
                        return 'Ingrese un número válido';
                      }
                      if (calorias < 0 || calorias > 5000) {
                        return 'Calorías debe estar entre 0 y 5000';
                      }
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 24),

                // Selector de intensidad
                _buildIntensidadSelector(),

                const SizedBox(height: 24),

                // Checkbox de completado
                InkWell(
                  onTap: () {
                    setState(() {
                      _completado = !_completado;
                    });
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _completado
                          ? AppColors.success.withOpacity(0.1)
                          : AppColors.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _completado
                            ? AppColors.success
                            : AppColors.border,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _completado
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: _completado
                              ? AppColors.success
                              : AppColors.textSecondary,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Entrenamiento completado',
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: _completado
                                      ? AppColors.success
                                      : AppColors.textPrimary,
                                  fontWeight: _completado
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                              if (!_completado) ...[
                                const SizedBox(height: 4),
                                Text(
                                  'Marcado como incompleto',
                                  style: AppTextStyles.caption.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Notas/ejercicios
                Text(
                  'Notas / Ejercicios Realizados',
                  style: AppTextStyles.h3.copyWith(color: AppColors.primary),
                ),

                const SizedBox(height: 16),

                AppTextField(
                  controller: _notasController,
                  label: 'Notas adicionales',
                  hint: 'Ej: 3x10 press banca, 4x12 fondos...',
                  maxLines: 4,
                  prefixIcon: Icons.notes,
                ),

                const SizedBox(height: 32),

                // Botones
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        text: 'Cancelar',
                        onPressed: _isLoading
                            ? null
                            : () => Navigator.of(context).pop(),
                        isOutlined: true,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: AppButton(
                        text: 'Guardar',
                        onPressed: _isLoading ? null : _guardarEntrenamiento,
                        isLoading: _isLoading,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
