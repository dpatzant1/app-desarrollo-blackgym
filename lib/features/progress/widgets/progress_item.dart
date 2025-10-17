import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/models/progreso.dart';

/// 📏 Widget de Item de Progreso
///
/// Card que muestra una medición individual del historial de progreso.
///
/// Muestra:
/// - Icono de báscula con fondo verde neón
/// - Peso en kg (destacado)
/// - Fecha de medición (formato corto)
/// - Notas opcionales (si existen)
/// - Botón de eliminar
///
/// Usado en:
/// - Tab de Progreso (lista de mediciones históricas)
class ProgressItem extends StatelessWidget {
  /// Medición de progreso
  final Progreso medicion;

  /// Callback al eliminar
  final VoidCallback onDelete;

  const ProgressItem({
    super.key,
    required this.medicion,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.cardWithBorder,
      child: Row(
        children: [
          // Icono de báscula
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.monitor_weight,
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),

          // Información
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Peso
                Text('${medicion.peso} kg', style: AppTextStyles.h3),
                const SizedBox(height: 4),

                // Fecha
                Text(
                  Formatters.dateShort(medicion.fechaMedicion),
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),

                // Notas (opcional)
                if (medicion.notas != null && medicion.notas!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    medicion.notas!,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                      fontStyle: FontStyle.italic,
                    ),
                    maxLines: 1,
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
            tooltip: 'Eliminar medición',
          ),
        ],
      ),
    );
  }
}
