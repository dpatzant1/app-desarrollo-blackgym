import 'package:flutter/material.dart';
import '../../../config/theme.dart';

/// 📊 Widget de Tarjeta de Estadística
///
/// Card reutilizable para mostrar estadísticas con:
/// - Icono superior
/// - Valor destacado (grande)
/// - Label descriptivo (pequeño)
/// - Color temático personalizable
///
/// Usado en:
/// - Tab de Progreso (peso, IMC, cambio)
/// - Tab de Entrenamientos (total, tiempo, racha)
class StatCard extends StatelessWidget {
  /// Icono de la estadística
  final IconData icon;

  /// Etiqueta descriptiva (ej: "Peso Actual", "Total", etc.)
  final String label;

  /// Valor principal a mostrar (ej: "75.5 kg", "15", "5 días")
  final String value;

  /// Color temático del icono y valor
  final Color color;

  const StatCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.cardWithBorder,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icono
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),

          // Valor
          Text(
            value,
            style: AppTextStyles.h2.copyWith(color: color),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),

          // Label
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
