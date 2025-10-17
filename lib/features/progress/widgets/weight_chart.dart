import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../config/theme.dart';
import '../../../shared/models/progreso.dart';

/// 📈 Widget de Gráfica de Peso
///
/// LineChart interactivo que muestra la evolución del peso corporal
/// a lo largo del tiempo usando fl_chart.
///
/// Características:
/// - Muestra las últimas 10 mediciones
/// - Curvas suavizadas (isCurved: true)
/// - Puntos interactivos con círculos
/// - Área degradada bajo la línea
/// - Ejes dinámicos (X: índices, Y: peso en kg)
/// - Colores tema Black Gym (neon green)
///
/// Usado en:
/// - Tab de Progreso (cuando hay 2+ mediciones)
class WeightChart extends StatelessWidget {
  /// Lista de mediciones de progreso (peso)
  final List<Progreso> historial;

  const WeightChart({super.key, required this.historial});

  @override
  Widget build(BuildContext context) {
    // Validar datos suficientes
    if (historial.isEmpty) {
      return _buildEmptyState();
    }

    if (historial.length == 1) {
      return _buildSingleDataPoint();
    }

    // Preparar datos para gráfica (últimas 10 mediciones)
    final data = historial.reversed.take(10).toList().reversed.toList();
    final spots = data.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value.peso);
    }).toList();

    // Calcular rango del eje Y
    final pesos = data.map((m) => m.peso).toList();
    final minPeso = pesos.reduce((a, b) => a < b ? a : b);
    final maxPeso = pesos.reduce((a, b) => a > b ? a : b);
    final range = maxPeso - minPeso;
    final minY = range > 0
        ? (minPeso - (range * 0.1)).floorToDouble()
        : minPeso - 5;
    final maxY = range > 0
        ? (maxPeso + (range * 0.1)).ceilToDouble()
        : maxPeso + 5;

    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          // Grid
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 1,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: AppColors.textSecondary.withValues(alpha: 0.1),
                strokeWidth: 1,
              );
            },
          ),

          // Títulos de los ejes
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  if (value.toInt() >= data.length) return const Text('');
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      '${value.toInt() + 1}',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                reservedSize: 42,
                getTitlesWidget: (value, meta) {
                  return Text(
                    '${value.toInt()} kg',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  );
                },
              ),
            ),
          ),

          // Bordes
          borderData: FlBorderData(
            show: true,
            border: Border.all(
              color: AppColors.textSecondary.withValues(alpha: 0.2),
            ),
          ),

          // Rango de ejes
          minX: 0,
          maxX: (data.length - 1).toDouble(),
          minY: minY,
          maxY: maxY,

          // Línea de datos
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: AppColors.primary,
              barWidth: 3,
              isStrokeCapRound: true,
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
                color: AppColors.primary.withValues(alpha: 0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Estado vacío (sin datos)
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          'No hay datos suficientes para la gráfica',
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  /// Estado con un solo dato
  Widget _buildSingleDataPoint() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.monitor_weight, size: 48, color: AppColors.primary),
            const SizedBox(height: 16),
            Text(
              '${historial.first.peso} kg',
              style: AppTextStyles.h1.copyWith(color: AppColors.primary),
            ),
            const SizedBox(height: 8),
            Text(
              'Registra más mediciones para ver la gráfica',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
