import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../../config/theme.dart';

/// ⏳ Indicador de carga personalizado de Black Gym
class AppLoadingIndicator extends StatelessWidget {
  final double size;
  final Color? color;
  final String? message;

  const AppLoadingIndicator({
    super.key,
    this.size = 50,
    this.color,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SpinKitFadingCircle(
            color: color ?? AppColors.primary,
            size: size,
          ),
          if (message != null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              message!,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

/// ⏳ Indicador de carga pequeño (inline)
class AppLoadingIndicatorSmall extends StatelessWidget {
  final double size;
  final Color? color;

  const AppLoadingIndicatorSmall({
    super.key,
    this.size = 20,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SpinKitThreeBounce(
      color: color ?? AppColors.primary,
      size: size,
    );
  }
}

/// ⏳ Overlay de carga (pantalla completa)
class AppLoadingOverlay extends StatelessWidget {
  final String? message;

  const AppLoadingOverlay({
    super.key,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background.withValues(alpha: 0.8),
      child: AppLoadingIndicator(
        message: message,
      ),
    );
  }
}

/// ⏳ Widget con estado de carga
class AppLoadingWidget extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  final String? loadingMessage;

  const AppLoadingWidget({
    super.key,
    required this.isLoading,
    required this.child,
    this.loadingMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return AppLoadingIndicator(message: loadingMessage);
    }
    return child;
  }
}

/// ⏳ Shimmer loading effect (skeleton)
class AppShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const AppShimmerLoading({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                AppColors.surface,
                AppColors.surface.withValues(alpha: 0.5),
                AppColors.surface,
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
        ),
      ),
    );
  }
}

/// ⏳ Card skeleton loading
class AppCardSkeleton extends StatelessWidget {
  const AppCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.mediumRadius,
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppShimmerLoading(
                width: 40,
                height: 40,
                borderRadius: AppRadius.sm,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppShimmerLoading(
                      width: double.infinity,
                      height: 16,
                      borderRadius: AppRadius.sm,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    AppShimmerLoading(
                      width: 150,
                      height: 12,
                      borderRadius: AppRadius.sm,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          AppShimmerLoading(
            width: double.infinity,
            height: 12,
            borderRadius: AppRadius.sm,
          ),
          const SizedBox(height: AppSpacing.xs),
          AppShimmerLoading(
            width: 200,
            height: 12,
            borderRadius: AppRadius.sm,
          ),
        ],
      ),
    );
  }
}
