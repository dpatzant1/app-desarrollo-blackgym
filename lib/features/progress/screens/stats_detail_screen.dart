import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../config/theme.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_view.dart';
import '../providers/progress_provider.dart';
import '../providers/workouts_provider.dart';

/// Pantalla de estadísticas detalladas con filtros y gráficas múltiples
class StatsDetailScreen extends StatefulWidget {
  const StatsDetailScreen({super.key});

  @override
  State<StatsDetailScreen> createState() => _StatsDetailScreenState();
}

class _StatsDetailScreenState extends State<StatsDetailScreen> {
  // Periodo seleccionado: semana, mes, año, total
  String _periodoSeleccionado = 'mes';

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  Future<void> _cargarDatos() async {
    final progressProvider = context.read<ProgressProvider>();
    final workoutsProvider = context.read<WorkoutsProvider>();

    await Future.wait([
      progressProvider.cargarHistorial(),
      workoutsProvider.cargarHistorial(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: 'Estadísticas Detalladas'),
      body: RefreshIndicator(
        onRefresh: _cargarDatos,
        color: AppColors.primary,
        backgroundColor: AppColors.cardBackground,
        child: Consumer2<ProgressProvider, WorkoutsProvider>(
          builder: (context, progressProvider, workoutsProvider, _) {
            if (progressProvider.isLoading || workoutsProvider.isLoading) {
              return const Center(child: AppLoadingIndicator());
            }

            if (progressProvider.hasError) {
              return AppErrorView(
                message:
                    progressProvider.errorMessage ??
                    'Error al cargar estadísticas',
                onRetry: _cargarDatos,
              );
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filtros de periodo
                  _buildPeriodFilters(),

                  const SizedBox(height: AppSpacing.xl),

                  // Comparativas (inicio vs actual)
                  _buildComparativas(progressProvider),

                  const SizedBox(height: AppSpacing.xl),

                  // Gráfica de peso a lo largo del tiempo
                  _buildWeightChart(progressProvider),

                  const SizedBox(height: AppSpacing.xl),

                  // Gráfica de IMC
                  _buildIMCChart(progressProvider),

                  const SizedBox(height: AppSpacing.xl),

                  // Gráfica de entrenamientos por semana
                  _buildWorkoutsChart(workoutsProvider),

                  const SizedBox(height: AppSpacing.xl),

                  // Gráfica de calorías quemadas
                  _buildCaloriesChart(workoutsProvider),

                  const SizedBox(height: AppSpacing.xl),

                  // Logros y racha actual
                  _buildAchievements(progressProvider, workoutsProvider),

                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// Filtros de periodo (semana/mes/año/total)
  Widget _buildPeriodFilters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Periodo de análisis', style: AppTextStyles.h3),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            _buildPeriodChip('semana', 'Semana'),
            const SizedBox(width: AppSpacing.sm),
            _buildPeriodChip('mes', 'Mes'),
            const SizedBox(width: AppSpacing.sm),
            _buildPeriodChip('año', 'Año'),
            const SizedBox(width: AppSpacing.sm),
            _buildPeriodChip('total', 'Total'),
          ],
        ),
      ],
    );
  }

  Widget _buildPeriodChip(String value, String label) {
    final isSelected = _periodoSeleccionado == value;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _periodoSeleccionado = value;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.sm,
            horizontal: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isSelected
                  ? AppColors.textPrimary
                  : AppColors.textSecondary,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  /// Comparativas (inicio vs actual)
  Widget _buildComparativas(ProgressProvider provider) {
    final historial = _filtrarPorPeriodo(provider.historial);

    if (historial.isEmpty) {
      return const SizedBox.shrink();
    }

    final primero = historial.last; // El más antiguo (lista invertida)
    final ultimo = historial.first; // El más reciente

    final pesoInicial = primero.peso;
    final pesoActual = ultimo.peso;
    final cambioPeso = pesoActual - pesoInicial;

    final imcInicial = primero.altura != null && primero.altura! > 0
        ? pesoInicial / (primero.altura! * primero.altura!)
        : null;
    final imcActual = ultimo.altura != null && ultimo.altura! > 0
        ? pesoActual / (ultimo.altura! * ultimo.altura!)
        : null;
    final cambioIMC = imcInicial != null && imcActual != null
        ? imcActual - imcInicial
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Comparativa: Inicio vs Actual', style: AppTextStyles.h3),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: _buildComparativaCard(
                'Peso',
                '${pesoInicial.toStringAsFixed(1)} kg',
                '${pesoActual.toStringAsFixed(1)} kg',
                cambioPeso,
                'kg',
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _buildComparativaCard(
                'IMC',
                imcInicial != null ? imcInicial.toStringAsFixed(1) : 'N/A',
                imcActual != null ? imcActual.toStringAsFixed(1) : 'N/A',
                cambioIMC,
                '',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildComparativaCard(
    String titulo,
    String valorInicial,
    String valorActual,
    double? cambio,
    String unidad,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text('Inicial: $valorInicial', style: AppTextStyles.bodyMedium),
          Text(
            'Actual: $valorActual',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (cambio != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Icon(
                  cambio > 0 ? Icons.arrow_upward : Icons.arrow_downward,
                  size: 16,
                  color: cambio > 0 ? AppColors.error : AppColors.success,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  '${cambio.abs().toStringAsFixed(1)} $unidad',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: cambio > 0 ? AppColors.error : AppColors.success,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// Gráfica de peso a lo largo del tiempo
  Widget _buildWeightChart(ProgressProvider provider) {
    final historial = _filtrarPorPeriodo(provider.historial);

    if (historial.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Peso a lo largo del tiempo', style: AppTextStyles.h3),
        const SizedBox(height: AppSpacing.md),
        Container(
          height: 250,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
          ),
          child: LineChart(_buildWeightLineChartData(historial)),
        ),
      ],
    );
  }

  LineChartData _buildWeightLineChartData(List<dynamic> historial) {
    // Convertir historial a spots (x=índice, y=peso)
    final spots = <FlSpot>[];
    for (int i = 0; i < historial.length; i++) {
      spots.add(FlSpot(i.toDouble(), historial[i].peso));
    }

    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: AppColors.border.withOpacity(0.3),
            strokeWidth: 1,
          );
        },
      ),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 40,
            getTitlesWidget: (value, meta) {
              return Text(
                '${value.toInt()} kg',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              );
            },
          ),
        ),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            getTitlesWidget: (value, meta) {
              final index = value.toInt();
              if (index < 0 || index >= historial.length) {
                return const SizedBox.shrink();
              }

              final fecha = historial[index].fecha;
              final dateFormat = DateFormat('dd/MM');

              return Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  dateFormat.format(fecha),
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              );
            },
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          color: AppColors.primary,
          barWidth: 3,
          dotData: FlDotData(
            show: true,
            getDotPainter: (spot, percent, barData, index) {
              return FlDotCirclePainter(
                radius: 4,
                color: AppColors.primary,
                strokeWidth: 2,
                strokeColor: AppColors.background,
              );
            },
          ),
          belowBarData: BarAreaData(
            show: true,
            color: AppColors.primary.withOpacity(0.1),
          ),
        ),
      ],
    );
  }

  /// Gráfica de IMC
  Widget _buildIMCChart(ProgressProvider provider) {
    final historial = _filtrarPorPeriodo(
      provider.historial,
    ).where((p) => p.altura != null && p.altura! > 0).toList();

    if (historial.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Índice de Masa Corporal (IMC)', style: AppTextStyles.h3),
        const SizedBox(height: AppSpacing.md),
        Container(
          height: 250,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
          ),
          child: LineChart(_buildIMCLineChartData(historial)),
        ),
      ],
    );
  }

  LineChartData _buildIMCLineChartData(List<dynamic> historial) {
    final spots = <FlSpot>[];
    for (int i = 0; i < historial.length; i++) {
      final p = historial[i];
      final imc = p.peso / (p.altura! * p.altura!);
      spots.add(FlSpot(i.toDouble(), imc));
    }

    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: AppColors.border.withOpacity(0.3),
            strokeWidth: 1,
          );
        },
      ),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 40,
            getTitlesWidget: (value, meta) {
              return Text(
                value.toStringAsFixed(1),
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              );
            },
          ),
        ),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            getTitlesWidget: (value, meta) {
              final index = value.toInt();
              if (index < 0 || index >= historial.length) {
                return const SizedBox.shrink();
              }

              final fecha = historial[index].fecha;
              final dateFormat = DateFormat('dd/MM');

              return Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  dateFormat.format(fecha),
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              );
            },
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          color: AppColors.warning,
          barWidth: 3,
          dotData: FlDotData(
            show: true,
            getDotPainter: (spot, percent, barData, index) {
              return FlDotCirclePainter(
                radius: 4,
                color: AppColors.warning,
                strokeWidth: 2,
                strokeColor: AppColors.background,
              );
            },
          ),
          belowBarData: BarAreaData(
            show: true,
            color: AppColors.warning.withOpacity(0.1),
          ),
        ),
      ],
    );
  }

  /// Gráfica de entrenamientos por semana
  Widget _buildWorkoutsChart(WorkoutsProvider provider) {
    final historial = _filtrarEntrenamientosPorPeriodo(provider.historial);

    if (historial.isEmpty) {
      return const SizedBox.shrink();
    }

    // Agrupar por semana
    final entrenamientosPorSemana = _agruparPorSemana(historial);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Entrenamientos por semana', style: AppTextStyles.h3),
        const SizedBox(height: AppSpacing.md),
        Container(
          height: 250,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
          ),
          child: BarChart(_buildWorkoutsBarChartData(entrenamientosPorSemana)),
        ),
      ],
    );
  }

  BarChartData _buildWorkoutsBarChartData(
    Map<String, int> entrenamientosPorSemana,
  ) {
    final entries = entrenamientosPorSemana.entries.toList();

    return BarChartData(
      alignment: BarChartAlignment.spaceAround,
      maxY: (entries.map((e) => e.value).reduce((a, b) => a > b ? a : b) + 2)
          .toDouble(),
      barGroups: entries.asMap().entries.map((entry) {
        final index = entry.key;
        final count = entry.value.value;

        return BarChartGroupData(
          x: index,
          barRods: [
            BarChartRodData(
              toY: count.toDouble(),
              color: AppColors.success,
              width: 20,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(4),
              ),
            ),
          ],
        );
      }).toList(),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 40,
            getTitlesWidget: (value, meta) {
              return Text(
                value.toInt().toString(),
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              );
            },
          ),
        ),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            getTitlesWidget: (value, meta) {
              final index = value.toInt();
              if (index < 0 || index >= entries.length) {
                return const SizedBox.shrink();
              }

              final semana = entries[index].key;

              return Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  semana,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              );
            },
          ),
        ),
      ),
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: AppColors.border.withOpacity(0.3),
            strokeWidth: 1,
          );
        },
      ),
      borderData: FlBorderData(show: false),
    );
  }

  /// Gráfica de calorías quemadas
  Widget _buildCaloriesChart(WorkoutsProvider provider) {
    final historial = _filtrarEntrenamientosPorPeriodo(provider.historial)
        .where((e) => e.caloriasQuemadas != null && e.caloriasQuemadas! > 0)
        .toList();

    if (historial.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Calorías quemadas', style: AppTextStyles.h3),
        const SizedBox(height: AppSpacing.md),
        Container(
          height: 250,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
          ),
          child: BarChart(_buildCaloriesBarChartData(historial)),
        ),
      ],
    );
  }

  BarChartData _buildCaloriesBarChartData(List<dynamic> historial) {
    return BarChartData(
      alignment: BarChartAlignment.spaceAround,
      maxY:
          (historial
                      .map((e) => e.caloriasQuemadas)
                      .reduce((a, b) => a > b ? a : b) +
                  50)
              .toDouble(),
      barGroups: historial.asMap().entries.map((entry) {
        final index = entry.key;
        final calorias = entry.value.caloriasQuemadas;

        return BarChartGroupData(
          x: index,
          barRods: [
            BarChartRodData(
              toY: calorias.toDouble(),
              color: AppColors.error,
              width: 20,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(4),
              ),
            ),
          ],
        );
      }).toList(),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 50,
            getTitlesWidget: (value, meta) {
              return Text(
                '${value.toInt()} cal',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              );
            },
          ),
        ),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            getTitlesWidget: (value, meta) {
              final index = value.toInt();
              if (index < 0 || index >= historial.length) {
                return const SizedBox.shrink();
              }

              final fecha = historial[index].fecha;
              final dateFormat = DateFormat('dd/MM');

              return Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  dateFormat.format(fecha),
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              );
            },
          ),
        ),
      ),
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: AppColors.border.withOpacity(0.3),
            strokeWidth: 1,
          );
        },
      ),
      borderData: FlBorderData(show: false),
    );
  }

  /// Logros y racha actual
  Widget _buildAchievements(
    ProgressProvider progressProvider,
    WorkoutsProvider workoutsProvider,
  ) {
    final estadisticas = workoutsProvider.estadisticas;
    final rachaActual = estadisticas?.resumen.rachaActualDias ?? 0;
    final totalEntrenamientos = estadisticas?.resumen.totalEntrenamientos ?? 0;
    final totalTiempo = estadisticas?.resumen.totalMinutos ?? 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Logros y Racha', style: AppTextStyles.h3),
        const SizedBox(height: AppSpacing.md),

        // Racha actual
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withOpacity(0.2),
                AppColors.primary.withOpacity(0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.primary),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.local_fire_department,
                  color: AppColors.textPrimary,
                  size: 32,
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Racha Actual',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '$rachaActual días',
                      style: AppTextStyles.h2.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '¡Sigue así! 💪',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // Otros logros
        Row(
          children: [
            Expanded(
              child: _buildAchievementCard(
                Icons.fitness_center,
                'Entrenamientos',
                totalEntrenamientos.toString(),
                AppColors.success,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _buildAchievementCard(
                Icons.timer,
                'Tiempo Total',
                '${(totalTiempo / 60).toStringAsFixed(0)} hrs',
                AppColors.warning,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAchievementCard(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: AppSpacing.sm),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            style: AppTextStyles.h3.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// Filtrar progreso por periodo seleccionado
  List<dynamic> _filtrarPorPeriodo(List<dynamic> historial) {
    if (_periodoSeleccionado == 'total') {
      return historial;
    }

    final ahora = DateTime.now();
    DateTime fechaLimite;

    switch (_periodoSeleccionado) {
      case 'semana':
        fechaLimite = ahora.subtract(const Duration(days: 7));
        break;
      case 'mes':
        fechaLimite = ahora.subtract(const Duration(days: 30));
        break;
      case 'año':
        fechaLimite = ahora.subtract(const Duration(days: 365));
        break;
      default:
        return historial;
    }

    return historial.where((p) => p.fecha.isAfter(fechaLimite)).toList();
  }

  /// Filtrar entrenamientos por periodo seleccionado
  List<dynamic> _filtrarEntrenamientosPorPeriodo(List<dynamic> historial) {
    if (_periodoSeleccionado == 'total') {
      return historial;
    }

    final ahora = DateTime.now();
    DateTime fechaLimite;

    switch (_periodoSeleccionado) {
      case 'semana':
        fechaLimite = ahora.subtract(const Duration(days: 7));
        break;
      case 'mes':
        fechaLimite = ahora.subtract(const Duration(days: 30));
        break;
      case 'año':
        fechaLimite = ahora.subtract(const Duration(days: 365));
        break;
      default:
        return historial;
    }

    return historial.where((e) => e.fecha.isAfter(fechaLimite)).toList();
  }

  /// Agrupar entrenamientos por semana
  Map<String, int> _agruparPorSemana(List<dynamic> entrenamientos) {
    final Map<String, int> resultado = {};

    for (final entrenamiento in entrenamientos) {
      final fecha = entrenamiento.fecha;

      // Calcular el inicio de la semana (lunes)
      final inicioSemana = fecha.subtract(Duration(days: fecha.weekday - 1));
      final semanaKey = DateFormat('dd/MM').format(inicioSemana);

      resultado[semanaKey] = (resultado[semanaKey] ?? 0) + 1;
    }

    return resultado;
  }
}
