import 'package:flutter/material.dart';
import '../../config/theme.dart';
import 'app_button.dart';

/// ❌ Vista de error personalizada de Black Gym
class AppErrorView extends StatelessWidget {
  final String? title;
  final String? message;
  final IconData? icon;
  final String? buttonText;
  final VoidCallback? onRetry;
  final bool showButton;

  const AppErrorView({
    super.key,
    this.title,
    this.message,
    this.icon,
    this.buttonText,
    this.onRetry,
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
            // Ícono de error
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.error.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                icon ?? Icons.error_outline,
                size: 50,
                color: AppColors.error,
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Título
            Text(
              title ?? '¡Oops! Algo salió mal',
              style: AppTextStyles.h3.copyWith(
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: AppSpacing.sm),
            
            // Mensaje
            Text(
              message ?? 'Ocurrió un error inesperado. Por favor, intenta nuevamente.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            
            // Botón de reintentar
            if (showButton && onRetry != null) ...[
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                text: buttonText ?? 'Intentar de nuevo',
                onPressed: onRetry,
                icon: Icons.refresh,
                isFullWidth: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// ❌ Vista de error de red
class AppNetworkErrorView extends StatelessWidget {
  final VoidCallback? onRetry;

  const AppNetworkErrorView({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return AppErrorView(
      title: 'Sin conexión',
      message: 'No hay conexión a internet. Verifica tu conexión y vuelve a intentar.',
      icon: Icons.wifi_off,
      onRetry: onRetry,
    );
  }
}

/// ❌ Vista de error 404 (no encontrado)
class AppNotFoundView extends StatelessWidget {
  final String? message;
  final VoidCallback? onGoBack;

  const AppNotFoundView({
    super.key,
    this.message,
    this.onGoBack,
  });

  @override
  Widget build(BuildContext context) {
    return AppErrorView(
      title: 'No encontrado',
      message: message ?? 'El recurso que buscas no existe.',
      icon: Icons.search_off,
      buttonText: 'Volver',
      onRetry: onGoBack ?? () => Navigator.of(context).pop(),
    );
  }
}

/// ❌ Vista de error de permisos
class AppPermissionErrorView extends StatelessWidget {
  final String? message;
  final VoidCallback? onRequestPermission;

  const AppPermissionErrorView({
    super.key,
    this.message,
    this.onRequestPermission,
  });

  @override
  Widget build(BuildContext context) {
    return AppErrorView(
      title: 'Permiso denegado',
      message: message ?? 'No tienes los permisos necesarios para acceder a este recurso.',
      icon: Icons.block,
      buttonText: 'Solicitar permiso',
      onRetry: onRequestPermission,
    );
  }
}

/// ❌ Snackbar de error
class AppErrorSnackbar {
  static void show(
    BuildContext context, {
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              Icons.error_outline,
              color: AppColors.textPrimary,
            ),
            const SizedBox(width: AppSpacing.sm),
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
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                  Text(
                    message,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.error,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
        ),
        margin: const EdgeInsets.all(AppSpacing.md),
      ),
    );
  }
}

/// ✅ Snackbar de éxito
class AppSuccessSnackbar {
  static void show(
    BuildContext context, {
    required String message,
    String? title,
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              Icons.check_circle_outline,
              color: AppColors.background,
            ),
            const SizedBox(width: AppSpacing.sm),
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
                        color: AppColors.background,
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                  Text(
                    message,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.background,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.success,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
        ),
        margin: const EdgeInsets.all(AppSpacing.md),
      ),
    );
  }
}
