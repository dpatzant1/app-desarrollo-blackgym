import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../config/theme.dart';
import '../../../core/utils/snackbar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../providers/progress_provider.dart';

/// Dialog para registrar un nuevo progreso
///
/// Permite al usuario registrar:
/// - Mediciones principales: peso, altura, grasa corporal, masa muscular
/// - Mediciones opcionales: cintura, pecho, brazos, piernas
/// - Notas adicionales
/// - Fecha de medición (por defecto hoy)
///
/// Calcula automáticamente el IMC cuando hay peso y altura.
class AddProgressDialog extends StatefulWidget {
  const AddProgressDialog({super.key});

  @override
  State<AddProgressDialog> createState() => _AddProgressDialogState();
}

class _AddProgressDialogState extends State<AddProgressDialog> {
  final _formKey = GlobalKey<FormState>();

  // Controllers para campos principales
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();
  final _grasaCorporalController = TextEditingController();
  final _masaMuscularController = TextEditingController();

  // Controllers para medidas opcionales
  final _cinturaController = TextEditingController();
  final _pechoController = TextEditingController();
  final _brazosController = TextEditingController();
  final _piernasController = TextEditingController();

  // Controller para notas
  final _notasController = TextEditingController();

  // Fecha seleccionada (por defecto hoy)
  DateTime _fechaSeleccionada = DateTime.now();

  // IMC calculado
  double? _imcCalculado;

  // Estado de carga
  bool _isLoading = false;

  @override
  void dispose() {
    _pesoController.dispose();
    _alturaController.dispose();
    _grasaCorporalController.dispose();
    _masaMuscularController.dispose();
    _cinturaController.dispose();
    _pechoController.dispose();
    _brazosController.dispose();
    _piernasController.dispose();
    _notasController.dispose();
    super.dispose();
  }

  /// Calcula el IMC cuando cambian peso o altura
  void _calcularIMC() {
    final peso = double.tryParse(_pesoController.text);
    final altura = double.tryParse(_alturaController.text);

    if (peso != null && altura != null && altura > 0) {
      setState(() {
        _imcCalculado = peso / (altura * altura);
      });
    } else {
      setState(() {
        _imcCalculado = null;
      });
    }
  }

  /// Muestra el selector de fecha
  Future<void> _seleccionarFecha() async {
    final fechaActual = DateTime.now();
    final primerFecha = fechaActual.subtract(
      const Duration(days: 365 * 5),
    ); // 5 años atrás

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

  /// Guarda el progreso
  Future<void> _guardarProgreso() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final progressProvider = context.read<ProgressProvider>();

      // Preparar datos
      final datos = <String, dynamic>{
        'peso': double.parse(_pesoController.text),
        'fechaMedicion': _fechaSeleccionada.toIso8601String(),
      };

      // Agregar altura si está presente
      if (_alturaController.text.isNotEmpty) {
        datos['altura'] = double.parse(_alturaController.text);
      }

      // Agregar grasa corporal si está presente
      if (_grasaCorporalController.text.isNotEmpty) {
        datos['grasaCorporal'] = double.parse(_grasaCorporalController.text);
      }

      // Agregar masa muscular si está presente
      if (_masaMuscularController.text.isNotEmpty) {
        datos['masaMuscular'] = double.parse(_masaMuscularController.text);
      }

      // Agregar medidas opcionales si están presentes
      if (_cinturaController.text.isNotEmpty) {
        datos['cintura'] = double.parse(_cinturaController.text);
      }

      if (_pechoController.text.isNotEmpty) {
        datos['pecho'] = double.parse(_pechoController.text);
      }

      if (_brazosController.text.isNotEmpty) {
        datos['brazos'] = double.parse(_brazosController.text);
      }

      if (_piernasController.text.isNotEmpty) {
        datos['piernas'] = double.parse(_piernasController.text);
      }

      // Agregar notas si están presentes
      if (_notasController.text.isNotEmpty) {
        datos['notas'] = _notasController.text;
      }

      // Registrar progreso (usando el método con parámetros nombrados)
      final exito = await progressProvider.registrarProgreso(
        peso: datos['peso'],
        notas: datos['notas'],
      );

      if (mounted) {
        if (exito) {
          // Cerrar dialog
          Navigator.of(context).pop();

          // Mostrar mensaje de éxito
          AppSnackbar.success(
            context,
            message: 'Progreso registrado exitosamente',
          );
        } else {
          AppSnackbar.error(context, message: 'Error al registrar el progreso');
        }
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.error(context, message: 'Error al registrar progreso: $e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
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
                        'Registrar Progreso',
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

                // Sección: Mediciones Principales
                Text(
                  'Mediciones Principales',
                  style: AppTextStyles.h3.copyWith(color: AppColors.primary),
                ),

                const SizedBox(height: 16),

                // Peso (obligatorio)
                AppTextField(
                  controller: _pesoController,
                  label: 'Peso (kg) *',
                  hint: 'Ej: 75.5',
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.monitor_weight,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'El peso es obligatorio';
                    }
                    final peso = double.tryParse(value);
                    if (peso == null) {
                      return 'Ingrese un número válido';
                    }
                    if (peso < 1 || peso > 500) {
                      return 'Peso debe estar entre 1 y 500 kg';
                    }
                    return null;
                  },
                  onChanged: (_) => _calcularIMC(),
                ),

                const SizedBox(height: 16),

                // Altura (opcional)
                AppTextField(
                  controller: _alturaController,
                  label: 'Altura (m)',
                  hint: 'Ej: 1.75',
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.height,
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final altura = double.tryParse(value);
                      if (altura == null) {
                        return 'Ingrese un número válido';
                      }
                      if (altura < 0.5 || altura > 3) {
                        return 'Altura debe estar entre 0.5 y 3 m';
                      }
                    }
                    return null;
                  },
                  onChanged: (_) => _calcularIMC(),
                ),

                const SizedBox(height: 16),

                // Grasa Corporal (opcional)
                AppTextField(
                  controller: _grasaCorporalController,
                  label: 'Grasa Corporal (%)',
                  hint: 'Ej: 15.5',
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.pie_chart,
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final grasa = double.tryParse(value);
                      if (grasa == null) {
                        return 'Ingrese un número válido';
                      }
                      if (grasa < 0 || grasa > 100) {
                        return 'Grasa corporal debe estar entre 0 y 100%';
                      }
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Masa Muscular (opcional)
                AppTextField(
                  controller: _masaMuscularController,
                  label: 'Masa Muscular (kg)',
                  hint: 'Ej: 35.2',
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.accessibility_new,
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final masa = double.tryParse(value);
                      if (masa == null) {
                        return 'Ingrese un número válido';
                      }
                      if (masa < 0 || masa > 300) {
                        return 'Masa muscular debe estar entre 0 y 300 kg';
                      }
                    }
                    return null;
                  },
                ),

                // IMC Calculado
                if (_imcCalculado != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.calculate,
                          color: AppColors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'IMC Calculado: ${_imcCalculado!.toStringAsFixed(1)}',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 24),

                // Sección: Medidas Opcionales
                Text(
                  'Medidas Opcionales (cm)',
                  style: AppTextStyles.h3.copyWith(color: AppColors.primary),
                ),

                const SizedBox(height: 16),

                // Cintura
                AppTextField(
                  controller: _cinturaController,
                  label: 'Cintura',
                  hint: 'Ej: 85.0',
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.straighten,
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final medida = double.tryParse(value);
                      if (medida == null) {
                        return 'Ingrese un número válido';
                      }
                      if (medida < 0 || medida > 500) {
                        return 'Medida debe estar entre 0 y 500 cm';
                      }
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Pecho
                AppTextField(
                  controller: _pechoController,
                  label: 'Pecho',
                  hint: 'Ej: 100.0',
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.straighten,
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final medida = double.tryParse(value);
                      if (medida == null) {
                        return 'Ingrese un número válido';
                      }
                      if (medida < 0 || medida > 500) {
                        return 'Medida debe estar entre 0 y 500 cm';
                      }
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Brazos
                AppTextField(
                  controller: _brazosController,
                  label: 'Brazos',
                  hint: 'Ej: 35.0',
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.straighten,
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final medida = double.tryParse(value);
                      if (medida == null) {
                        return 'Ingrese un número válido';
                      }
                      if (medida < 0 || medida > 500) {
                        return 'Medida debe estar entre 0 y 500 cm';
                      }
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Piernas
                AppTextField(
                  controller: _piernasController,
                  label: 'Piernas',
                  hint: 'Ej: 55.0',
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.straighten,
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final medida = double.tryParse(value);
                      if (medida == null) {
                        return 'Ingrese un número válido';
                      }
                      if (medida < 0 || medida > 500) {
                        return 'Medida debe estar entre 0 y 500 cm';
                      }
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 24),

                // Notas
                Text(
                  'Notas',
                  style: AppTextStyles.h3.copyWith(color: AppColors.primary),
                ),

                const SizedBox(height: 16),

                AppTextField(
                  controller: _notasController,
                  label: 'Notas adicionales',
                  hint: 'Ej: Me siento con más energía...',
                  maxLines: 3,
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
                        onPressed: _isLoading ? null : _guardarProgreso,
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
