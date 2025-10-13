import 'package:flutter/material.dart';
import '../../config/theme.dart';

/// 🍿 Helpers para mostrar snackbars en Black Gym
class AppSnackbar {
  AppSnackbar._();

  // ============================================================================
  // ✅ SNACKBAR DE ÉXITO
  // ============================================================================

  /// Muestra snackbar de éxito (verde)
  static void success(
    BuildContext context, {
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    _show(
      context,
      message: message,
      title: title,
      backgroundColor: AppColors.success,
      icon: Icons.check_circle,
      duration: duration,
      action: action,
    );
  }

  // ============================================================================
  // ❌ SNACKBAR DE ERROR
  // ============================================================================

  /// Muestra snackbar de error (rojo)
  static void error(
    BuildContext context, {
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 4),
    SnackBarAction? action,
  }) {
    _show(
      context,
      message: message,
      title: title,
      backgroundColor: AppColors.error,
      icon: Icons.error,
      duration: duration,
      action: action,
    );
  }

  // ============================================================================
  // ⚠️ SNACKBAR DE ADVERTENCIA
  // ============================================================================

  /// Muestra snackbar de advertencia (amarillo)
  static void warning(
    BuildContext context, {
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    _show(
      context,
      message: message,
      title: title,
      backgroundColor: AppColors.warning,
      icon: Icons.warning,
      duration: duration,
      action: action,
    );
  }

  // ============================================================================
  // ℹ️ SNACKBAR DE INFORMACIÓN
  // ============================================================================

  /// Muestra snackbar de información (azul/verde neón)
  static void info(
    BuildContext context, {
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    _show(
      context,
      message: message,
      title: title,
      backgroundColor: AppColors.primary,
      icon: Icons.info,
      duration: duration,
      action: action,
    );
  }

  // ============================================================================
  // 📝 SNACKBAR SIMPLE
  // ============================================================================

  /// Muestra snackbar simple (sin icono, color personalizado)
  static void show(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 2),
    Color? backgroundColor,
    SnackBarAction? action,
  }) {
    _show(
      context,
      message: message,
      backgroundColor: backgroundColor ?? AppColors.surface,
      duration: duration,
      action: action,
      showIcon: false,
    );
  }

  // ============================================================================
  // 🎨 MÉTODO PRIVADO PRINCIPAL
  // ============================================================================

  static void _show(
    BuildContext context, {
    required String message,
    String? title,
    required Color backgroundColor,
    IconData? icon,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
    bool showIcon = true,
  }) {
    // Determinar el color del texto según el fondo
    final isDark = backgroundColor == AppColors.surface || 
                  backgroundColor == AppColors.cardBackground;
    final textColor = isDark ? AppColors.textPrimary : AppColors.background;

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            if (showIcon && icon != null) ...[
              Icon(
                icon,
                color: textColor,
                size: 24,
              ),
              const SizedBox(width: AppSpacing.sm),
            ],
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null) ...[
                    Text(
                      title,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                  Text(
                    message,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: backgroundColor,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
        ),
        margin: const EdgeInsets.all(AppSpacing.md),
        action: action != null
            ? SnackBarAction(
                label: action.label,
                textColor: textColor,
                onPressed: action.onPressed,
              )
            : null,
      ),
    );
  }

  // ============================================================================
  // 🔄 SNACKBAR CON LOADING
  // ============================================================================

  /// Muestra snackbar con indicador de loading
  static void loading(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 10),
  }) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.textPrimary),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                message,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.surface,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
        ),
        margin: const EdgeInsets.all(AppSpacing.md),
      ),
    );
  }

  // ============================================================================
  // 🎯 SNACKBARS ESPECÍFICOS DE BLACK GYM
  // ============================================================================

  /// Snackbar para item agregado al carrito
  static void addedToCart(
    BuildContext context, {
    required String productName,
  }) {
    success(
      context,
      title: 'Agregado al carrito',
      message: productName,
      action: SnackBarAction(
        label: 'Ver carrito',
        onPressed: () {
          // Navegar al carrito (implementar después)
        },
      ),
    );
  }

  /// Snackbar para rutina generada con IA
  static void routineGenerated(BuildContext context) {
    success(
      context,
      title: '¡Rutina generada!',
      message: 'Tu rutina personalizada está lista',
      duration: const Duration(seconds: 2),
    );
  }

  /// Snackbar para orden confirmada
  static void orderConfirmed(
    BuildContext context, {
    required String orderNumber,
  }) {
    success(
      context,
      title: '¡Orden confirmada!',
      message: 'Número de orden: $orderNumber',
      duration: const Duration(seconds: 4),
    );
  }

  /// Snackbar para progreso registrado
  static void progressSaved(BuildContext context) {
    success(
      context,
      message: 'Progreso registrado exitosamente',
      duration: const Duration(seconds: 2),
    );
  }

  /// Snackbar para sesión cerrada
  static void loggedOut(BuildContext context) {
    info(
      context,
      message: 'Sesión cerrada correctamente',
      duration: const Duration(seconds: 2),
    );
  }

  /// Snackbar para sin conexión
  static void noConnection(BuildContext context) {
    error(
      context,
      title: 'Sin conexión',
      message: 'Verifica tu conexión a internet',
      duration: const Duration(seconds: 5),
      action: SnackBarAction(
        label: 'Reintentar',
        onPressed: () {
          // Reintentar conexión
        },
      ),
    );
  }

  /// Snackbar para datos guardados
  static void saved(BuildContext context, {String message = 'Cambios guardados'}) {
    success(
      context,
      message: message,
      duration: const Duration(seconds: 2),
    );
  }

  /// Snackbar para datos eliminados
  static void deleted(BuildContext context, {String message = 'Eliminado correctamente'}) {
    success(
      context,
      message: message,
      duration: const Duration(seconds: 2),
    );
  }

  // ============================================================================
  // 🧹 UTILIDADES
  // ============================================================================

  /// Cierra todos los snackbars activos
  static void clear(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();
  }

  /// Cierra el snackbar actual
  static void hide(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
  }
}
