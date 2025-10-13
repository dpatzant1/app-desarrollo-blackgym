import 'package:flutter/material.dart';
import '../../config/theme.dart';
import 'app_button.dart';

/// 📭 Vista de estado vacío personalizada de Black Gym
class AppEmptyState extends StatelessWidget {
  final String? title;
  final String? message;
  final IconData? icon;
  final String? buttonText;
  final VoidCallback? onAction;
  final bool showButton;

  const AppEmptyState({
    super.key,
    this.title,
    this.message,
    this.icon,
    this.buttonText,
    this.onAction,
    this.showButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Ícono
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                icon ?? Icons.inbox_outlined,
                size: 60,
                color: AppColors.primary,
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Título
            Text(
              title ?? 'No hay nada aquí',
              style: AppTextStyles.h3.copyWith(
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: AppSpacing.sm),
            
            // Mensaje
            Text(
              message ?? 'Aún no hay contenido para mostrar.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            
            // Botón de acción
            if (showButton && onAction != null) ...[
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                text: buttonText ?? 'Comenzar',
                onPressed: onAction,
                icon: Icons.add,
                isFullWidth: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 📭 Estado vacío de carrito
class AppEmptyCartState extends StatelessWidget {
  final VoidCallback? onGoShopping;

  const AppEmptyCartState({
    super.key,
    this.onGoShopping,
  });

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      title: 'Carrito vacío',
      message: 'No tienes productos en tu carrito.\n¡Agrega algunos para comenzar!',
      icon: Icons.shopping_cart_outlined,
      buttonText: 'Ir a la tienda',
      onAction: onGoShopping,
    );
  }
}

/// 📭 Estado vacío de rutinas
class AppEmptyRoutinesState extends StatelessWidget {
  final VoidCallback? onCreateRoutine;

  const AppEmptyRoutinesState({
    super.key,
    this.onCreateRoutine,
  });

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      title: 'Sin rutinas',
      message: 'Aún no tienes rutinas de entrenamiento.\n¡Genera una con IA o créala manualmente!',
      icon: Icons.fitness_center,
      buttonText: 'Crear rutina',
      onAction: onCreateRoutine,
    );
  }
}

/// 📭 Estado vacío de progreso
class AppEmptyProgressState extends StatelessWidget {
  final VoidCallback? onAddProgress;

  const AppEmptyProgressState({
    super.key,
    this.onAddProgress,
  });

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      title: 'Sin registro de progreso',
      message: 'Comienza a registrar tus mediciones para ver tu evolución.',
      icon: Icons.show_chart,
      buttonText: 'Registrar progreso',
      onAction: onAddProgress,
    );
  }
}

/// 📭 Estado vacío de órdenes
class AppEmptyOrdersState extends StatelessWidget {
  final VoidCallback? onGoShopping;

  const AppEmptyOrdersState({
    super.key,
    this.onGoShopping,
  });

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      title: 'Sin órdenes',
      message: 'Aún no has realizado ninguna compra.',
      icon: Icons.receipt_long_outlined,
      buttonText: 'Ver productos',
      onAction: onGoShopping,
    );
  }
}

/// 📭 Estado vacío de búsqueda
class AppEmptySearchState extends StatelessWidget {
  final String? searchQuery;

  const AppEmptySearchState({
    super.key,
    this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      title: 'Sin resultados',
      message: searchQuery != null
          ? 'No se encontraron resultados para "$searchQuery".\nIntenta con otra búsqueda.'
          : 'No se encontraron resultados.',
      icon: Icons.search_off,
      showButton: false,
    );
  }
}

/// 📭 Estado vacío de recomendaciones
class AppEmptyRecommendationsState extends StatelessWidget {
  final VoidCallback? onGenerate;

  const AppEmptyRecommendationsState({
    super.key,
    this.onGenerate,
  });

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      title: 'Sin recomendaciones',
      message: 'Aún no tienes recomendaciones personalizadas.\n¡Genera algunas con IA!',
      icon: Icons.auto_awesome,
      buttonText: 'Generar recomendaciones',
      onAction: onGenerate,
    );
  }
}
