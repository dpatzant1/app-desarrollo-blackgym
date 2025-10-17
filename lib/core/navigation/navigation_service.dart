/// 🧭 NAVIGATION SERVICE - BLACK GYM
///
/// Servicio singleton para navegación global sin BuildContext.
/// Permite navegar desde servicios, providers y otros lugares
/// donde no hay acceso directo al BuildContext.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationService {
  // Singleton pattern
  NavigationService._();
  static final NavigationService instance = NavigationService._();

  /// GlobalKey para acceder al NavigatorState desde cualquier lugar
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// Obtiene el BuildContext actual
  BuildContext? get context => navigatorKey.currentContext;

  /// Navega a una ruta específica
  void navigateTo(String route, {Object? extra}) {
    final ctx = context;
    if (ctx != null) {
      ctx.go(route, extra: extra);
    }
  }

  /// Navega reemplazando la ruta actual
  void navigateAndReplace(String route, {Object? extra}) {
    final ctx = context;
    if (ctx != null) {
      ctx.pushReplacement(route, extra: extra);
    }
  }

  /// Navega y limpia todo el stack de navegación
  void navigateAndRemoveUntil(String route) {
    final ctx = context;
    if (ctx != null) {
      while (ctx.canPop()) {
        ctx.pop();
      }
      ctx.go(route);
    }
  }

  /// Vuelve a la pantalla anterior
  void goBack<T>([T? result]) {
    final ctx = context;
    if (ctx != null && ctx.canPop()) {
      ctx.pop(result);
    }
  }

  /// Muestra un diálogo
  Future<T?> showDialogGlobal<T>(Widget dialog) async {
    final ctx = context;
    if (ctx != null) {
      return showDialog<T>(context: ctx, builder: (_) => dialog);
    }
    return null;
  }

  /// Muestra un SnackBar
  void showSnackBar(String message, {bool isError = false}) {
    final ctx = context;
    if (ctx != null) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? Colors.red : null,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }
}
