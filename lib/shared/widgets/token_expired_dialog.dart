///  🔐 TOKEN EXPIRED DIALOG - BLACK GYM
///
/// Diálogo que se muestra cuando la sesión del usuario expira.
/// Informa al usuario y lo redirige automáticamente al login.

import 'package:flutter/material.dart';
import '../../config/theme.dart';

class TokenExpiredDialog extends StatelessWidget {
  const TokenExpiredDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.cardBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: AppColors.primary.withOpacity(0.3)),
      ),
      icon: Icon(Icons.lock_clock_rounded, size: 64, color: AppColors.primary),
      title: const Text(
        '⏰ Sesión Expirada',
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Tu sesión ha caducado por seguridad.\nInicia sesión nuevamente para continuar.',
            style: TextStyle(color: Colors.white70, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          LinearProgressIndicator(
            backgroundColor: AppColors.surface,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
          const SizedBox(height: 12),
          Text(
            'Redirigiendo al login...',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// Muestra el diálogo de sesión expirada
  static void show(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const TokenExpiredDialog(),
    );
  }
}
