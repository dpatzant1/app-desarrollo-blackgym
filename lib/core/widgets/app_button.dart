import 'package:flutter/material.dart';
import '../../config/theme.dart';

/// 🔘 Botón personalizado de Black Gym
/// Botón con estilo verde neón sobre negro, con estados de loading y disabled
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final bool isFullWidth;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? height;
  final double? fontSize;
  final EdgeInsets? padding;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.isFullWidth = true,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.height,
    this.fontSize,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    // Si está en loading, el botón está disabled
    final bool isDisabled = onPressed == null || isLoading;

    final Widget buttonContent = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                isOutlined ? AppColors.primary : AppColors.background,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  color: _getTextColor(),
                  size: fontSize ?? 16,
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
              Text(
                text,
                style: TextStyle(
                  color: _getTextColor(),
                  fontSize: fontSize ?? 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          );

    if (isOutlined) {
      return SizedBox(
        width: isFullWidth ? double.infinity : null,
        height: height ?? 56,
        child: OutlinedButton(
          onPressed: isDisabled ? null : onPressed,
          style: OutlinedButton.styleFrom(
            padding: padding ?? const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            side: BorderSide(
              color: isDisabled ? AppColors.textTertiary : AppColors.primary,
              width: 2,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.mediumRadius,
            ),
            backgroundColor: Colors.transparent,
          ),
          child: buttonContent,
        ),
      );
    }

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: height ?? 56,
      child: ElevatedButton(
        onPressed: isDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          padding: padding ?? const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          backgroundColor: backgroundColor ?? AppColors.primary,
          disabledBackgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.mediumRadius,
          ),
          elevation: 0,
        ),
        child: buttonContent,
      ),
    );
  }

  Color _getTextColor() {
    if (textColor != null) return textColor!;
    if (isOutlined) return AppColors.primary;
    return AppColors.background;
  }
}

/// 🔘 Botón de texto simple
class AppTextButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? textColor;
  final double? fontSize;

  const AppTextButton({
    super.key,
    required this.text,
    this.onPressed,
    this.textColor,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: textColor ?? AppColors.primary,
          fontSize: fontSize ?? 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

/// 🔘 Botón con ícono (sin texto)
class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        borderRadius: BorderRadius.circular(size / 4),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: iconColor ?? AppColors.primary,
          size: size * 0.5,
        ),
        padding: EdgeInsets.zero,
      ),
    );
  }
}
