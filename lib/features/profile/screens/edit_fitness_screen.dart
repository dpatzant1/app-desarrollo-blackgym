import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/theme.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/utils/snackbar.dart';
import '../providers/profile_provider.dart';

/// 💪 Pantalla de Editar Datos Fitness
///
/// Permite al usuario editar sus datos relacionados con fitness:
/// - Objetivo (perder peso, ganar masa muscular, mantenimiento)
/// - Peso (kg)
/// - Altura (m)
///
/// Incluye validaciones de rangos y cálculo de IMC en tiempo real.
class EditFitnessScreen extends StatefulWidget {
  const EditFitnessScreen({super.key});

  @override
  State<EditFitnessScreen> createState() => _EditFitnessScreenState();
}

class _EditFitnessScreenState extends State<EditFitnessScreen> {
  final _formKey = GlobalKey<FormState>();
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();

  String? _objetivo;
  bool _isLoading = false;
  bool _hasChanges = false;
  double? _imcCalculado;

  // Opciones de objetivo
  final List<Map<String, String>> _objetivos = [
    {'value': 'perder_peso', 'label': 'Perder Peso'},
    {'value': 'ganar_masa_muscular', 'label': 'Ganar Masa Muscular'},
    {'value': 'mantenimiento', 'label': 'Mantenimiento'},
    {'value': 'tonificar', 'label': 'Tonificar'},
  ];

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  void _cargarDatos() {
    final provider = context.read<ProfileProvider>();
    final user = provider.user;

    if (user != null) {
      _objetivo = user.objetivo;
      if (user.peso != null) {
        _pesoController.text = user.peso!.toStringAsFixed(1);
      }
      if (user.altura != null) {
        _alturaController.text = user.altura!.toStringAsFixed(2);
      }

      // Calcular IMC inicial si hay datos
      _calcularIMC();
    }

    // Detectar cambios
    _pesoController.addListener(_detectChanges);
    _alturaController.addListener(_detectChanges);
  }

  void _detectChanges() {
    final provider = context.read<ProfileProvider>();
    final user = provider.user;

    if (user == null) return;

    final pesoChanged =
        _pesoController.text.isNotEmpty &&
        double.tryParse(_pesoController.text) != user.peso;
    final alturaChanged =
        _alturaController.text.isNotEmpty &&
        double.tryParse(_alturaController.text) != user.altura;
    final objetivoChanged = _objetivo != user.objetivo;

    final hasChanges = pesoChanged || alturaChanged || objetivoChanged;

    if (hasChanges != _hasChanges) {
      setState(() {
        _hasChanges = hasChanges;
      });
    }

    // Recalcular IMC si cambian peso o altura
    if (pesoChanged || alturaChanged) {
      _calcularIMC();
    }
  }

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

  @override
  void dispose() {
    _pesoController.dispose();
    _alturaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: 'Editar Datos Fitness'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título
              Text(
                'Datos de Entrenamiento',
                style: AppTextStyles.h3.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                'Actualiza tu objetivo y medidas corporales',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 32),

              // Selector de Objetivo
              Text(
                'Objetivo de Entrenamiento',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(_objetivos.length, (index) {
                final objetivo = _objetivos[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: _objetivo == objetivo['value']
                        ? AppColors.primary.withValues(alpha: 0.15)
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _objetivo == objetivo['value']
                          ? AppColors.primary
                          : AppColors.border.withValues(alpha: 0.3),
                      width: _objetivo == objetivo['value'] ? 2 : 1,
                    ),
                  ),
                  child: RadioListTile<String>(
                    value: objetivo['value']!,
                    groupValue: _objetivo,
                    onChanged: _isLoading
                        ? null
                        : (value) {
                            setState(() {
                              _objetivo = value;
                            });
                            _detectChanges();
                          },
                    title: Text(
                      objetivo['label']!,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: _objetivo == objetivo['value']
                            ? Colors.white
                            : AppColors.textSecondary,
                        fontWeight: _objetivo == objetivo['value']
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                    activeColor: AppColors.primary,
                  ),
                );
              }),

              const SizedBox(height: 24),

              // Campo Peso
              AppTextField(
                controller: _pesoController,
                label: 'Peso (kg)',
                hint: 'Ej: 70.5',
                prefixIcon: Icons.monitor_weight,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.next,
                enabled: !_isLoading,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return null; // Opcional
                  }
                  final peso = double.tryParse(value.trim());
                  if (peso == null) {
                    return 'Peso inválido';
                  }
                  if (peso < 1 || peso > 500) {
                    return 'Peso debe estar entre 1 y 500 kg';
                  }
                  return null;
                },
                onChanged: (_) {
                  _calcularIMC();
                  _detectChanges();
                },
              ),

              const SizedBox(height: 20),

              // Campo Altura
              AppTextField(
                controller: _alturaController,
                label: 'Altura (m)',
                hint: 'Ej: 1.75',
                prefixIcon: Icons.height,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.done,
                enabled: !_isLoading,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return null; // Opcional
                  }
                  final altura = double.tryParse(value.trim());
                  if (altura == null) {
                    return 'Altura inválida';
                  }
                  if (altura < 0.5 || altura > 3) {
                    return 'Altura debe estar entre 0.5 y 3 m';
                  }
                  return null;
                },
                onChanged: (_) {
                  _calcularIMC();
                  _detectChanges();
                },
                onSubmitted: (_) => _handleSave(),
              ),

              const SizedBox(height: 24),

              // Card de IMC calculado
              if (_imcCalculado != null) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _getImcColor(_imcCalculado).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _getImcColor(_imcCalculado).withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calculate,
                            color: _getImcColor(_imcCalculado),
                            size: 24,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'IMC Calculado',
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _imcCalculado!.toStringAsFixed(1),
                        style: AppTextStyles.h1.copyWith(
                          color: _getImcColor(_imcCalculado),
                          fontSize: 48,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _getImcCategoria(_imcCalculado),
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],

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
                        'Estos datos nos ayudarán a generar rutinas y recomendaciones personalizadas',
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

  /// Obtener color según IMC
  Color _getImcColor(double? imc) {
    if (imc == null) return Colors.white;
    if (imc < 18.5) return Colors.blue;
    if (imc < 25) return AppColors.primary; // Normal
    if (imc < 30) return Colors.orange;
    return Colors.red;
  }

  /// Obtener categoría según IMC
  String _getImcCategoria(double? imc) {
    if (imc == null) return '';
    if (imc < 18.5) return 'Bajo peso';
    if (imc < 25) return 'Peso normal';
    if (imc < 30) return 'Sobrepeso';
    return 'Obesidad';
  }

  /// Manejar guardado
  Future<void> _handleSave() async {
    // Validar formulario
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Obtener valores
    final objetivo = _objetivo;
    final peso = _pesoController.text.isNotEmpty
        ? double.tryParse(_pesoController.text)
        : null;
    final altura = _alturaController.text.isNotEmpty
        ? double.tryParse(_alturaController.text)
        : null;

    // Verificar que al menos un campo tenga valor
    if (objetivo == null && peso == null && altura == null) {
      AppSnackbar.info(context, message: 'Debes completar al menos un campo');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final provider = context.read<ProfileProvider>();

      // Actualizar datos fitness
      final success = await provider.actualizarDatosFitness(
        objetivo: objetivo,
        peso: peso,
        altura: altura,
      );

      if (!mounted) return;

      if (success) {
        AppSnackbar.success(
          context,
          message: 'Datos fitness actualizados correctamente',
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
          message: provider.errorMessage ?? 'Error al actualizar datos fitness',
        );
      }
    } catch (e) {
      if (!mounted) return;

      AppSnackbar.error(
        context,
        message: 'Error inesperado al actualizar datos fitness',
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
