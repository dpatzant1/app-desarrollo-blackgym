import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/theme.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/utils/logger.dart';
import '../providers/progress_provider.dart';
import '../providers/workouts_provider.dart';
import '../widgets/stat_card.dart';
import '../widgets/weight_chart.dart';
import '../widgets/progress_item.dart';
import '../widgets/workout_card.dart';

/// 📈 Pantalla Principal de Progreso y Entrenamientos
///
/// Pantalla con 2 tabs:
/// 1. Progreso: Peso, IMC, gráficas, historial de mediciones
/// 2. Entrenamientos: Historial, estadísticas, filtros
class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Cargar datos al iniciar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadInitialData();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// Cargar datos iniciales
  void _loadInitialData() {
    AppLogger.i('📈 ProgressScreen: Cargando datos iniciales...');
    context.read<ProgressProvider>().cargarHistorial();
    context.read<WorkoutsProvider>().cargarHistorial();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Mi Progreso'),
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primary,
          indicatorWeight: 3,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          labelStyle: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.bold,
          ),
          tabs: const [
            Tab(text: 'PROGRESO'),
            Tab(text: 'ENTRENAMIENTOS'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [_ProgressTab(), _WorkoutsTab()],
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  /// Construir FAB según tab activo
  Widget _buildFAB() {
    return AnimatedBuilder(
      animation: _tabController,
      builder: (context, child) {
        final isProgressTab = _tabController.index == 0;

        return FloatingActionButton.extended(
          onPressed: () => _handleFABPress(isProgressTab),
          backgroundColor: AppColors.primary,
          icon: Icon(
            isProgressTab ? Icons.add : Icons.fitness_center,
            color: AppColors.background,
          ),
          label: Text(
            isProgressTab ? 'Registrar Progreso' : 'Registrar Entrenamiento',
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.background,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );
  }

  /// Manejar presión del FAB
  void _handleFABPress(bool isProgressTab) {
    if (isProgressTab) {
      _showAddProgressDialog();
    } else {
      _showAddWorkoutDialog();
    }
  }

  /// Mostrar diálogo para agregar progreso
  void _showAddProgressDialog() {
    // TODO: Implementar en fase siguiente
    AppLogger.d('📈 Mostrar diálogo de registrar progreso');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Diálogo de progreso (próxima fase)'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  /// Mostrar diálogo para agregar entrenamiento
  void _showAddWorkoutDialog() {
    // TODO: Implementar en fase siguiente
    AppLogger.d('🏋️ Mostrar diálogo de registrar entrenamiento');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Diálogo de entrenamiento (próxima fase)'),
        backgroundColor: AppColors.primary,
      ),
    );
  }
}

// ============================================================================
// TAB DE PROGRESO
// ============================================================================

class _ProgressTab extends StatelessWidget {
  const _ProgressTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<ProgressProvider>(
      builder: (context, provider, child) {
        // Estado de loading
        if (provider.isLoading && !provider.hasData) {
          return const Center(child: AppLoadingIndicator());
        }

        // Estado de error
        if (provider.hasError && !provider.hasData) {
          return AppErrorView(
            message: provider.errorMessage ?? 'Error al cargar progreso',
            onRetry: () => provider.cargarHistorial(forzarRecarga: true),
          );
        }

        // Estado vacío
        if (!provider.hasData) {
          return const AppEmptyState(
            icon: Icons.monitor_weight,
            title: 'No hay mediciones',
            message: 'Comienza a registrar tu progreso para ver estadísticas',
            showButton: false,
          );
        }

        // Contenido principal
        return RefreshIndicator(
          onRefresh: () => provider.refresh(),
          color: AppColors.primary,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cards de estadísticas
                _buildStatsCards(provider),
                const SizedBox(height: 24),

                // Gráfica de peso
                if (provider.historial.length >= 2) ...[
                  _buildWeightChart(provider),
                  const SizedBox(height: 24),
                ],

                // Título de historial
                Text('Historial de Mediciones', style: AppTextStyles.h2),
                const SizedBox(height: 16),

                // Lista de mediciones
                _buildProgressList(provider),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Cards de estadísticas principales
  Widget _buildStatsCards(ProgressProvider provider) {
    final ultimaMedicion = provider.ultimaMedicion;
    final estadisticas = provider.estadisticas;

    return Row(
      children: [
        // Card: Peso Actual
        Expanded(
          child: StatCard(
            icon: Icons.monitor_weight,
            label: 'Peso Actual',
            value: ultimaMedicion != null
                ? '${ultimaMedicion.peso} kg'
                : '-- kg',
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),

        // Card: IMC (simplificado)
        Expanded(
          child: StatCard(
            icon: Icons.analytics,
            label: 'IMC',
            value: '--',
            color: AppColors.info,
          ),
        ),
        const SizedBox(width: 12),

        // Card: Cambio
        Expanded(
          child: StatCard(
            icon: Icons.trending_up,
            label: 'Cambio',
            value: estadisticas?.comparacion.diferencias.peso != null
                ? '${estadisticas!.comparacion.diferencias.peso > 0 ? '+' : ''}${estadisticas.comparacion.diferencias.peso.toStringAsFixed(1)} kg'
                : '-- kg',
            color: _getChangeColor(
              estadisticas?.comparacion.diferencias.peso ?? 0,
            ),
          ),
        ),
      ],
    );
  }

  /// Obtener color según el cambio
  Color _getChangeColor(double cambio) {
    if (cambio > 0) return AppColors.success;
    if (cambio < 0) return AppColors.error;
    return AppColors.textSecondary;
  }

  /// Gráfica de peso
  Widget _buildWeightChart(ProgressProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.cardWithBorder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Evolución de Peso', style: AppTextStyles.h3),
          const SizedBox(height: 16),
          WeightChart(historial: provider.historial),
        ],
      ),
    );
  }

  /// Lista de mediciones
  Widget _buildProgressList(ProgressProvider provider) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: provider.historial.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final medicion = provider.historial[index];
        return ProgressItem(
          medicion: medicion,
          onDelete: () => _handleDeleteProgress(context, provider, medicion.id),
        );
      },
    );
  }

  /// Manejar eliminación de progreso
  void _handleDeleteProgress(
    BuildContext context,
    ProgressProvider provider,
    int id,
  ) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: const Text('Eliminar Medición'),
        content: const Text('¿Estás seguro de eliminar esta medición?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Cancelar',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Eliminar', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      final exito = await provider.eliminarProgreso(id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              exito ? 'Medición eliminada' : 'Error: ${provider.errorMessage}',
            ),
            backgroundColor: exito ? AppColors.success : AppColors.error,
          ),
        );
      }
    }
  }
}

// ============================================================================
// TAB DE ENTRENAMIENTOS
// ============================================================================

class _WorkoutsTab extends StatelessWidget {
  const _WorkoutsTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutsProvider>(
      builder: (context, provider, child) {
        // Estado de loading
        if (provider.isLoading && !provider.hasData) {
          return const Center(child: AppLoadingIndicator());
        }

        // Estado de error
        if (provider.hasError && !provider.hasData) {
          return AppErrorView(
            message: provider.errorMessage ?? 'Error al cargar entrenamientos',
            onRetry: () => provider.cargarHistorial(forzarRecarga: true),
          );
        }

        // Estado vacío
        if (!provider.hasData) {
          return const AppEmptyState(
            icon: Icons.fitness_center,
            title: 'No hay entrenamientos',
            message:
                'Comienza a registrar tus entrenamientos para ver estadísticas',
            showButton: false,
          );
        }

        // Contenido principal
        return RefreshIndicator(
          onRefresh: () => provider.refresh(),
          color: AppColors.primary,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cards de estadísticas
                _buildStatsCards(provider),
                const SizedBox(height: 24),

                // Filtros (placeholder)
                _buildFiltersSection(context, provider),
                const SizedBox(height: 24),

                // Título de historial
                Text('Historial de Entrenamientos', style: AppTextStyles.h2),
                const SizedBox(height: 16),

                // Lista de entrenamientos
                _buildWorkoutsList(provider),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Cards de estadísticas de entrenamientos
  Widget _buildStatsCards(WorkoutsProvider provider) {
    final stats = provider.estadisticas;

    return Row(
      children: [
        // Card: Total Entrenamientos
        Expanded(
          child: StatCard(
            icon: Icons.fitness_center,
            label: 'Total',
            value:
                '${stats?.resumen.totalEntrenamientos ?? provider.historial.length}',
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),

        // Card: Tiempo Total
        Expanded(
          child: StatCard(
            icon: Icons.schedule,
            label: 'Tiempo',
            value: stats != null
                ? stats.resumen.totalHoras
                : '${provider.duracionTotal} min',
            color: AppColors.info,
          ),
        ),
        const SizedBox(width: 12),

        // Card: Racha
        Expanded(
          child: StatCard(
            icon: Icons.local_fire_department,
            label: 'Racha',
            value: stats?.resumen.tieneRacha == true
                ? '${stats!.resumen.rachaActualDias} días'
                : '0 días',
            color: AppColors.warning,
          ),
        ),
      ],
    );
  }

  /// Sección de filtros (placeholder)
  Widget _buildFiltersSection(BuildContext context, WorkoutsProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.cardWithBorder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Filtros', style: AppTextStyles.h3),
              if (provider.hasFilters)
                TextButton(
                  onPressed: () => provider.limpiarFiltros(),
                  child: Text(
                    'Limpiar',
                    style: TextStyle(color: AppColors.error),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Filtros avanzados (próxima fase)',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  /// Lista de entrenamientos
  Widget _buildWorkoutsList(WorkoutsProvider provider) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: provider.historial.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final entrenamiento = provider.historial[index];
        return WorkoutCard(
          entrenamiento: entrenamiento,
          onDelete: () =>
              _handleDeleteWorkout(context, provider, entrenamiento.id),
        );
      },
    );
  }

  /// Manejar eliminación de entrenamiento
  void _handleDeleteWorkout(
    BuildContext context,
    WorkoutsProvider provider,
    int id,
  ) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        title: const Text('Eliminar Entrenamiento'),
        content: const Text('¿Estás seguro de eliminar este entrenamiento?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Cancelar',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Eliminar', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      final exito = await provider.eliminarEntrenamiento(id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              exito
                  ? 'Entrenamiento eliminado'
                  : 'Error: ${provider.errorMessage}',
            ),
            backgroundColor: exito ? AppColors.success : AppColors.error,
          ),
        );
      }
    }
  }
}
