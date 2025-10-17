import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/models/entrenamiento.dart';

/// 🏋️ Widget de Card de Entrenamiento
///
/// Card que muestra un entrenamiento individual del historial.
///
/// Muestra:
/// - Icono de pesas con color según estado (verde: completado, naranja: incompleto)
/// - Nombre de rutina (o "Entrenamiento libre")
/// - Duración en minutos
/// - Fecha del entrenamiento
/// - Notas opcionales (si existen)
/// - Botón de eliminar
///
/// Usado en:
/// - Tab de Entrenamientos (lista de historial)
class WorkoutCard extends StatelessWidget {
  /// Entrenamiento a mostrar
  final Entrenamiento entrenamiento;

  /// Callback al eliminar
  final VoidCallback onDelete;

  const WorkoutCard({
    super.key,
    required this.entrenamiento,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    // Color según estado
    final statusColor = entrenamiento.completado
        ? AppColors.success
        : AppColors.warning;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.cardWithBorder,
      child: Row(
        children: [
          // Icono de entrenamiento
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.fitness_center, color: statusColor, size: 24),
          ),
          const SizedBox(width: 16),

          // Información
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nombre de rutina
                Text(
                  entrenamiento.rutinaNombre ?? 'Entrenamiento libre',
                  style: AppTextStyles.h3,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // Duración y fecha
                Row(
                  children: [
                    // Duración
                    Icon(
                      Icons.schedule,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${entrenamiento.duracionMinutos} min',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Fecha
                    Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        Formatters.dateShort(entrenamiento.fechaEntrenamiento),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                // Notas (opcional)
                if (entrenamiento.notas != null &&
                    entrenamiento.notas!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    entrenamiento.notas!,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                      fontStyle: FontStyle.italic,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),

          // Botón eliminar
          IconButton(
            onPressed: onDelete,
            icon: Icon(Icons.delete, color: AppColors.error),
            tooltip: 'Eliminar entrenamiento',
          ),
        ],
      ),
    );
  }
}
