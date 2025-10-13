import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../widgets/app_button.dart';

/// 🗨️ Helpers para mostrar diálogos en Black Gym
class AppDialogs {
  AppDialogs._();

  // ============================================================================
  // ✅ DIÁLOGO DE CONFIRMACIÓN
  // ============================================================================

  /// Muestra diálogo de confirmación con botones Sí/No
  static Future<bool> showConfirmation(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Sí',
    String cancelText = 'No',
    bool isDangerous = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
          side: BorderSide(
            color: isDangerous ? AppColors.error : AppColors.border,
            width: 1,
          ),
        ),
        title: Text(
          title,
          style: AppTextStyles.h4.copyWith(
            color: isDangerous ? AppColors.error : AppColors.textPrimary,
          ),
        ),
        content: Text(
          message,
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          AppTextButton(
            text: cancelText,
            onPressed: () => Navigator.of(context).pop(false),
          ),
          AppButton(
            text: confirmText,
            onPressed: () => Navigator.of(context).pop(true),
            isFullWidth: false,
            backgroundColor: isDangerous ? AppColors.error : null,
          ),
        ],
      ),
    );

    return result ?? false;
  }

  // ============================================================================
  // ℹ️ DIÁLOGO DE INFORMACIÓN
  // ============================================================================

  /// Muestra diálogo de información con botón OK
  static Future<void> showInfo(
    BuildContext context, {
    required String title,
    required String message,
    String buttonText = 'Entendido',
  }) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
          side: BorderSide(
            color: AppColors.border,
            width: 1,
          ),
        ),
        title: Text(
          title,
          style: AppTextStyles.h4,
        ),
        content: Text(
          message,
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          AppButton(
            text: buttonText,
            onPressed: () => Navigator.of(context).pop(),
            isFullWidth: false,
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // ✅ DIÁLOGO DE ÉXITO
  // ============================================================================

  /// Muestra diálogo de éxito
  static Future<void> showSuccess(
    BuildContext context, {
    required String title,
    required String message,
    String buttonText = 'Continuar',
  }) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
          side: BorderSide(
            color: AppColors.success,
            width: 1,
          ),
        ),
        title: Row(
          children: [
            Icon(
              Icons.check_circle,
              color: AppColors.success,
              size: 28,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.h4.copyWith(
                  color: AppColors.success,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          AppButton(
            text: buttonText,
            onPressed: () => Navigator.of(context).pop(),
            isFullWidth: false,
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // ❌ DIÁLOGO DE ERROR
  // ============================================================================

  /// Muestra diálogo de error
  static Future<void> showError(
    BuildContext context, {
    required String title,
    required String message,
    String buttonText = 'Cerrar',
    VoidCallback? onRetry,
  }) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
          side: BorderSide(
            color: AppColors.error,
            width: 1,
          ),
        ),
        title: Row(
          children: [
            Icon(
              Icons.error,
              color: AppColors.error,
              size: 28,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.h4.copyWith(
                  color: AppColors.error,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          if (onRetry != null)
            AppTextButton(
              text: 'Reintentar',
              onPressed: () {
                Navigator.of(context).pop();
                onRetry();
              },
            ),
          AppButton(
            text: buttonText,
            onPressed: () => Navigator.of(context).pop(),
            isFullWidth: false,
            isOutlined: onRetry != null,
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // ⚠️ DIÁLOGO DE ADVERTENCIA
  // ============================================================================

  /// Muestra diálogo de advertencia
  static Future<bool> showWarning(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Continuar',
    String cancelText = 'Cancelar',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
          side: BorderSide(
            color: AppColors.warning,
            width: 1,
          ),
        ),
        title: Row(
          children: [
            Icon(
              Icons.warning,
              color: AppColors.warning,
              size: 28,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.h4.copyWith(
                  color: AppColors.warning,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          AppTextButton(
            text: cancelText,
            onPressed: () => Navigator.of(context).pop(false),
          ),
          AppButton(
            text: confirmText,
            onPressed: () => Navigator.of(context).pop(true),
            isFullWidth: false,
            backgroundColor: AppColors.warning,
          ),
        ],
      ),
    );

    return result ?? false;
  }

  // ============================================================================
  // 📝 DIÁLOGO CON INPUT
  // ============================================================================

  /// Muestra diálogo con campo de texto
  static Future<String?> showInput(
    BuildContext context, {
    required String title,
    required String hint,
    String? initialValue,
    String confirmText = 'Guardar',
    String cancelText = 'Cancelar',
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) async {
    final controller = TextEditingController(text: initialValue);
    final formKey = GlobalKey<FormState>();

    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
          side: BorderSide(
            color: AppColors.border,
            width: 1,
          ),
        ),
        title: Text(
          title,
          style: AppTextStyles.h4,
        ),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            autofocus: true,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: AppTextStyles.bodyMedium,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
            validator: validator,
          ),
        ),
        actions: [
          AppTextButton(
            text: cancelText,
            onPressed: () => Navigator.of(context).pop(),
          ),
          AppButton(
            text: confirmText,
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.of(context).pop(controller.text);
              }
            },
            isFullWidth: false,
          ),
        ],
      ),
    );

    controller.dispose();
    return result;
  }

  // ============================================================================
  // 🔄 DIÁLOGO DE LOADING
  // ============================================================================

  /// Muestra diálogo de loading
  static void showLoading(
    BuildContext context, {
    String message = 'Cargando...',
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.mediumRadius,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                message,
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Cierra el diálogo de loading
  static void hideLoading(BuildContext context) {
    Navigator.of(context).pop();
  }

  // ============================================================================
  // 📋 DIÁLOGO CON OPCIONES
  // ============================================================================

  /// Muestra diálogo con lista de opciones
  static Future<T?> showOptions<T>(
    BuildContext context, {
    required String title,
    required List<DialogOption<T>> options,
  }) async {
    return await showDialog<T>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
          side: BorderSide(
            color: AppColors.border,
            width: 1,
          ),
        ),
        title: Text(
          title,
          style: AppTextStyles.h4,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: options.map((option) {
            return ListTile(
              leading: option.icon != null
                  ? Icon(option.icon, color: AppColors.primary)
                  : null,
              title: Text(
                option.label,
                style: AppTextStyles.bodyMedium,
              ),
              subtitle: option.subtitle != null
                  ? Text(
                      option.subtitle!,
                      style: AppTextStyles.caption,
                    )
                  : null,
              onTap: () => Navigator.of(context).pop(option.value),
            );
          }).toList(),
        ),
      ),
    );
  }

  // ============================================================================
  // 🎨 BOTTOM SHEET
  // ============================================================================

  /// Muestra bottom sheet personalizado
  static Future<T?> showBottomSheet<T>(
    BuildContext context, {
    required Widget child,
    bool isDismissible = true,
    bool enableDrag = true,
  }) async {
    return await showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.lg),
        ),
        side: BorderSide(
          color: AppColors.border,
          width: 1,
        ),
      ),
      builder: (context) => child,
    );
  }
}

/// 📋 Opción para diálogo de selección
class DialogOption<T> {
  final String label;
  final String? subtitle;
  final IconData? icon;
  final T value;

  const DialogOption({
    required this.label,
    this.subtitle,
    this.icon,
    required this.value,
  });
}
