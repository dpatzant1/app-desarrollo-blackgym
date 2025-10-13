/// 🛡️ ERROR HANDLER - BLACK GYM
/// 
/// Handler central para manejo de errores en toda la aplicación.
/// Convierte excepciones en failures y proporciona mensajes amigables al usuario.

import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../utils/logger.dart';
import '../utils/snackbar.dart';
import 'exceptions.dart';
import 'failures.dart';

/// Handler central de errores de la aplicación
class ErrorHandler {
  ErrorHandler._();

  // ============================================================================
  // 🔄 CONVERSIÓN DE ERRORES A FAILURES
  // ============================================================================

  /// Convierte cualquier error/excepción en un Failure
  static Failure handleError(dynamic error, {StackTrace? stackTrace}) {
    AppLogger.e('Error capturado: ${error.toString()}');

    // 1. Si ya es una AppException, convertir a Failure
    if (error is AppException) {
      return _appExceptionToFailure(error);
    }

    // 2. Si es DioException (errores de red)
    if (error is DioException) {
      return _handleDioError(error);
    }

    // 3. Si es SocketException (sin internet)
    if (error is SocketException) {
      return const NetworkFailure();
    }

    // 4. Si es TimeoutException
    if (error is TimeoutException) {
      return const TimeoutFailure();
    }

    // 5. Si es FormatException (error de parseo)
    if (error is FormatException) {
      return ParseFailure(
        message: 'Error al procesar datos: ${error.message}',
        error: error,
      );
    }

    // 6. Error desconocido
    return UnknownFailure(
      message: 'Error inesperado: ${error.toString()}',
      error: error,
    );
  }

  /// Convierte AppException en Failure correspondiente
  static Failure _appExceptionToFailure(AppException exception) {
    return switch (exception.runtimeType) {
      // Red y API
      ServerException => ServerFailure(
          message: exception.message,
          code: exception.code ?? 'SERVER_ERROR',
          error: exception.originalError,
        ),
      ClientException => ClientFailure(
          message: exception.message,
          statusCode: (exception as ClientException).statusCode,
          code: exception.code ?? 'CLIENT_ERROR',
          error: exception.originalError,
        ),
      NetworkException => NetworkFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      TimeoutException => TimeoutFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      ParseException => ParseFailure(
          message: exception.message,
          error: exception.originalError,
        ),

      // Autenticación
      UnauthorizedException => UnauthorizedFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      TokenExpiredException => TokenExpiredFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      InvalidCredentialsException => InvalidCredentialsFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      ForbiddenException => ForbiddenFailure(
          message: exception.message,
          error: exception.originalError,
        ),

      // Validación
      ValidationException => ValidationFailure(
          message: exception.message,
          errors: (exception as ValidationException).errors,
          error: exception.originalError,
        ),
      InvalidDataException => InvalidDataFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      MissingDataException => MissingDataFailure(
          message: exception.message,
          error: exception.originalError,
        ),

      // Tienda
      ProductNotFoundException => ProductNotFoundFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      OutOfStockException => OutOfStockFailure(
          message: exception.message,
          availableStock: (exception as OutOfStockException).availableStock,
          error: exception.originalError,
        ),
      OrderNotFoundException => OrderNotFoundFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      PaymentException => PaymentFailure(
          message: exception.message,
          error: exception.originalError,
        ),

      // Rutinas y Progreso
      RoutineNotFoundException => RoutineNotFoundFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      AIGenerationException => AIGenerationFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      RecommendationException => RecommendationFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      InvalidProgressException => InvalidProgressFailure(
          message: exception.message,
          error: exception.originalError,
        ),

      // Storage
      StorageReadException || StorageWriteException || StorageDeleteException => StorageFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      CacheException => CacheFailure(
          message: exception.message,
          error: exception.originalError,
        ),

      // Plataforma
      PermissionException => PermissionFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      PlatformException => PlatformFailure(
          message: exception.message,
          error: exception.originalError,
        ),

      // Generales
      NotFoundException => NotFoundFailure(
          message: exception.message,
          error: exception.originalError,
        ),
      CancelledException => CancelledFailure(
          message: exception.message,
          error: exception.originalError,
        ),

      // Default
      _ => UnknownFailure(
          message: exception.message,
          error: exception.originalError,
        ),
    };
  }

  /// Maneja errores de Dio (HTTP client)
  static Failure _handleDioError(DioException error) {
    AppLogger.apiError(
      error.requestOptions.method,
      error.requestOptions.path,
      error.response?.statusCode ?? 0,
    );

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutFailure();

      case DioExceptionType.badResponse:
        return _handleBadResponse(error);

      case DioExceptionType.cancel:
        return const CancelledFailure();

      case DioExceptionType.connectionError:
        return const NetworkFailure();

      case DioExceptionType.badCertificate:
        return const ServerFailure(
          message: 'Error de certificado de seguridad.',
          code: 'BAD_CERTIFICATE',
        );

      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return const NetworkFailure();
        }
        return UnknownFailure(
          message: 'Error de red desconocido: ${error.message}',
          error: error,
        );
    }
  }

  /// Maneja respuestas HTTP con error (4xx, 5xx)
  static Failure _handleBadResponse(DioException error) {
    final response = error.response;
    final statusCode = response?.statusCode ?? 0;
    final data = response?.data;

    // Extraer mensaje del backend si existe
    String? message;
    if (data is Map<String, dynamic>) {
      message = data['message'] as String? ?? 
                data['error'] as String? ?? 
                data['msg'] as String?;
    }

    // Mapear código de estado HTTP a Failure específico
    switch (statusCode) {
      case 400:
        return ClientFailure(
          message: message ?? 'Solicitud inválida.',
          statusCode: statusCode,
          error: error,
        );

      case 401:
        // Verificar si es token expirado
        if (message?.toLowerCase().contains('token') == true ||
            message?.toLowerCase().contains('expirado') == true) {
          return TokenExpiredFailure(message: message ?? 'Tu sesión ha expirado.', error: error);
        }
        return UnauthorizedFailure(message: message ?? 'No estás autenticado.', error: error);

      case 403:
        return ForbiddenFailure(message: message ?? 'No tienes permisos.', error: error);

      case 404:
        return NotFoundFailure(message: message ?? 'Recurso no encontrado.', error: error);

      case 409:
        // Verificar si es email duplicado
        if (message?.toLowerCase().contains('email') == true &&
            message?.toLowerCase().contains('existe') == true) {
          return DuplicateEmailFailure(message: message ?? 'Email ya registrado.', error: error);
        }
        return ClientFailure(
          message: message ?? 'Conflicto con el estado actual.',
          statusCode: statusCode,
          error: error,
        );

      case 422:
        // Error de validación
        Map<String, String>? errors;
        if (data is Map<String, dynamic> && data.containsKey('errors')) {
          errors = (data['errors'] as Map?)?.map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          );
        }
        return ValidationFailure(
          message: message ?? 'Datos de validación incorrectos.',
          errors: errors,
          error: error,
        );

      case 429:
        return ClientFailure(
          message: message ?? 'Demasiadas solicitudes. Espera un momento.',
          statusCode: statusCode,
          error: error,
        );

      case >= 500:
        return ServerFailure(
          message: message ?? 'Error del servidor. Intenta más tarde.',
          error: error,
        );

      default:
        return UnknownFailure(
          message: message ?? 'Error HTTP $statusCode',
          error: error,
        );
    }
  }

  // ============================================================================
  // 🎯 MANEJO DE ERRORES CON CALLBACK
  // ============================================================================

  /// Ejecuta una función de forma segura y maneja errores
  /// 
  /// Ejemplo:
  /// ```dart
  /// final result = await ErrorHandler.executeWithHandler(() async {
  ///   return await apiClient.getProductos();
  /// });
  /// ```
  static Future<T> executeWithHandler<T>(
    Future<T> Function() function, {
    T? defaultValue,
    bool shouldRethrow = false,
  }) async {
    try {
      return await function();
    } catch (e, stackTrace) {
      final failure = handleError(e, stackTrace: stackTrace);
      AppLogger.e('Error en executeWithHandler: ${failure.message}');

      if (shouldRethrow) {
        throw failure;
      }

      if (defaultValue != null) {
        return defaultValue;
      }

      rethrow;
    }
  }

  /// Ejecuta una función síncrona de forma segura
  static T executeWithHandlerSync<T>(
    T Function() function, {
    T? defaultValue,
    bool shouldRethrow = false,
  }) {
    try {
      return function();
    } catch (e, stackTrace) {
      final failure = handleError(e, stackTrace: stackTrace);
      AppLogger.e('Error en executeWithHandlerSync: ${failure.message}');

      if (shouldRethrow) {
        throw failure;
      }

      if (defaultValue != null) {
        return defaultValue;
      }

      rethrow;
    }
  }

  // ============================================================================
  // 📱 MOSTRAR ERRORES AL USUARIO
  // ============================================================================

  /// Muestra el error al usuario mediante Snackbar
  static void showError(BuildContext context, Failure failure) {
    AppLogger.w('Mostrando error al usuario: ${failure.message}');

    // Determinar tipo de snackbar según el failure
    if (failure is NetworkFailure) {
      AppSnackbar.noConnection(context);
    } else if (failure is UnauthorizedFailure || failure is TokenExpiredFailure) {
      AppSnackbar.error(
        context,
        message: failure.message,
        duration: const Duration(seconds: 5),
      );
    } else if (failure is ValidationFailure) {
      // Mostrar primer error de validación
      final firstError = failure.errors?.values.firstOrNull ?? failure.message;
      AppSnackbar.warning(context, message: firstError);
    } else if (failure is ServerFailure) {
      AppSnackbar.error(
        context,
        message: 'Error del servidor. Intenta más tarde.',
      );
    } else {
      AppSnackbar.error(context, message: failure.message);
    }
  }

  /// Muestra el error al usuario mediante Dialog
  static Future<void> showErrorDialog(
    BuildContext context,
    Failure failure, {
    VoidCallback? onRetry,
  }) async {
    AppLogger.w('Mostrando dialog de error: ${failure.message}');

    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(failure.message),
        actions: [
          if (onRetry != null)
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                onRetry();
              },
              child: const Text('Reintentar'),
            ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // 🔍 HELPERS
  // ============================================================================

  /// Verifica si un error es de red/conectividad
  static bool isNetworkError(dynamic error) {
    if (error is NetworkException || error is NetworkFailure) return true;
    if (error is SocketException) return true;
    if (error is DioException) {
      return error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.connectionTimeout ||
          error.error is SocketException;
    }
    return false;
  }

  /// Verifica si un error es de autenticación
  static bool isAuthError(dynamic error) {
    return error is UnauthorizedException ||
        error is UnauthorizedFailure ||
        error is TokenExpiredException ||
        error is TokenExpiredFailure;
  }

  /// Verifica si un error es recuperable (puede reintentar)
  static bool isRecoverable(Failure failure) {
    return failure is NetworkFailure ||
        failure is TimeoutFailure ||
        failure is ServerFailure;
  }

  /// Obtiene mensaje amigable para el usuario
  static String getUserFriendlyMessage(Failure failure) {
    // Si el failure ya tiene un mensaje amigable, usarlo
    if (failure.message.isNotEmpty && !failure.message.contains('Exception')) {
      return failure.message;
    }

    // Mensajes por defecto según tipo
    return switch (failure.runtimeType) {
      NetworkFailure => 'No hay conexión a internet',
      TimeoutFailure => 'La solicitud tardó demasiado',
      ServerFailure => 'Error del servidor',
      UnauthorizedFailure => 'Debes iniciar sesión',
      TokenExpiredFailure => 'Tu sesión expiró',
      ValidationFailure => 'Verifica los datos ingresados',
      NotFoundFailure => 'No encontrado',
      _ => 'Ocurrió un error inesperado',
    };
  }
}
