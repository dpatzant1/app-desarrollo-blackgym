/// 🔌 API INTERCEPTOR - BLACK GYM
///
/// Interceptor de Dio para:
/// - Agregar token JWT automáticamente
/// - Logging de requests y responses
/// - Manejo automático de errores
/// - Refresh de tokens (preparado para futuro)
/// - Auto-logout cuando el token expira

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/logger.dart';
import '../errors/exceptions.dart';

/// Interceptor principal para todas las peticiones HTTP
class ApiInterceptor extends Interceptor {
  final FlutterSecureStorage _secureStorage;

  ApiInterceptor(this._secureStorage);

  // ============================================================================
  // 📤 ANTES DE ENVIAR REQUEST
  // ============================================================================

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Log del request
    AppLogger.apiRequest(options.method, options.path);

    try {
      // ESPERAR a que se lea el token ANTES de continuar
      final token = await _secureStorage.read(key: 'auth_token');

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
        // Log con primeros 30 caracteres para debugging
        final tokenPreview = token.length > 30
            ? '${token.substring(0, 30)}...'
            : token;
        AppLogger.d('🔑 Token agregado: $tokenPreview');
      } else {
        AppLogger.w('⚠️ No se encontró token en SecureStorage');
        AppLogger.w(
          '⚠️ Request sin autenticación: ${options.method} ${options.path}',
        );
      }

      // Agregar headers adicionales
      options.headers['Content-Type'] = 'application/json';
      options.headers['Accept'] = 'application/json';

      // Continuar solo DESPUÉS de agregar el token
      handler.next(options);
    } catch (e) {
      AppLogger.e('❌ Error en interceptor onRequest: ${e.toString()}');
      handler.reject(
        DioException(
          requestOptions: options,
          error: 'Error al procesar la petición: $e',
          type: DioExceptionType.unknown,
        ),
      );
    }
  }

  // ============================================================================
  // ✅ RESPUESTA EXITOSA
  // ============================================================================

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Log de respuesta exitosa
    AppLogger.apiResponse(
      response.requestOptions.method,
      response.requestOptions.path,
      response.statusCode ?? 0,
    );

    // Verificar estructura de respuesta del backend
    if (response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;

      // Backend de Black Gym siempre responde con {success, data?, error?, message?}
      if (data.containsKey('success')) {
        final success = data['success'] as bool;

        if (!success) {
          // Respuesta con success: false
          final errorMessage =
              data['message'] as String? ??
              data['error'] as String? ??
              'Error desconocido del servidor';

          AppLogger.w('⚠️ Respuesta con success: false - $errorMessage');

          // Convertir a error apropiado
          final exception = _createExceptionFromResponse(
            response.statusCode ?? 500,
            errorMessage,
            data,
          );

          return handler.reject(
            DioException(
              requestOptions: response.requestOptions,
              response: response,
              type: DioExceptionType.badResponse,
              error: exception,
            ),
          );
        }
      }
    }

    // Continuar con respuesta exitosa
    handler.next(response);
  }

  // ============================================================================
  // ❌ MANEJO DE ERRORES
  // ============================================================================

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Log del error
    AppLogger.apiError(
      err.requestOptions.method,
      err.requestOptions.path,
      err.response?.statusCode ?? 0,
    );

    // Analizar tipo de error
    AppException exception;

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        exception = TimeoutException(
          message: 'La solicitud tardó demasiado tiempo. Intenta nuevamente.',
          originalError: err,
        );
        break;

      case DioExceptionType.badResponse:
        exception = await _handleBadResponse(err);

        // Solo loguear 401 para debugging
        if (err.response?.statusCode == 401) {
          final data = err.response?.data;
          String? message;

          if (data is Map<String, dynamic>) {
            message =
                data['message'] as String? ??
                data['error'] as String? ??
                data['msg'] as String?;
          }

          AppLogger.w('⚠️ Error 401 - No autorizado');
          AppLogger.w('⚠️ Mensaje del backend: $message');
          AppLogger.w(
            '⚠️ Verifica que el token se esté enviando correctamente',
          );

          // TODO: Auto-logout solo cuando sea necesario (después de 30 días)
          // Por ahora, el usuario puede hacer logout manual si es necesario
        }
        break;

      case DioExceptionType.cancel:
        exception = CancelledException(
          message: 'Solicitud cancelada.',
          originalError: err,
        );
        break;

      case DioExceptionType.connectionError:
        exception = NetworkException(
          message: 'No hay conexión a internet. Verifica tu conexión.',
          originalError: err,
        );
        break;

      case DioExceptionType.badCertificate:
        exception = const ServerException(
          message: 'Error de certificado de seguridad.',
          code: 'BAD_CERTIFICATE',
        );
        break;

      case DioExceptionType.unknown:
        // Verificar si es error de red
        if (err.error.toString().contains('SocketException') ||
            err.error.toString().contains('Network')) {
          exception = NetworkException(
            message: 'Error de conexión. Verifica tu internet.',
            originalError: err,
          );
        } else {
          exception = UnknownException(
            message: 'Error inesperado: ${err.message}',
            originalError: err,
          );
        }
        break;
    }

    // Crear nuevo DioException con la excepción personalizada
    final customError = DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: err.type,
      error: exception,
      message: exception.message,
    );

    // Rechazar con error personalizado
    handler.reject(customError);
  }

  // ============================================================================
  // 🔧 MÉTODOS AUXILIARES
  // ============================================================================

  /// Maneja respuestas HTTP con error (4xx, 5xx)
  Future<AppException> _handleBadResponse(DioException err) async {
    final response = err.response;
    final statusCode = response?.statusCode ?? 500;
    final data = response?.data;

    // Extraer mensaje del backend
    String? message;

    if (data is Map<String, dynamic>) {
      message =
          data['message'] as String? ??
          data['error'] as String? ??
          data['msg'] as String?;
    }

    // Crear excepción apropiada según código HTTP
    return _createExceptionFromResponse(statusCode, message, data);
  }

  /// Crea excepción apropiada según código HTTP y mensaje
  AppException _createExceptionFromResponse(
    int statusCode,
    String? message,
    Map<String, dynamic>? data,
  ) {
    switch (statusCode) {
      case 400:
        return ClientException(
          message: message ?? 'Solicitud inválida.',
          statusCode: statusCode,
        );

      case 401:
        // Verificar si es token expirado
        if (message?.toLowerCase().contains('token') == true ||
            message?.toLowerCase().contains('expirado') == true ||
            message?.toLowerCase().contains('expired') == true) {
          return TokenExpiredException(
            message:
                message ?? 'Tu sesión ha expirado. Inicia sesión nuevamente.',
          );
        }
        return UnauthorizedException(
          message: message ?? 'No estás autenticado. Inicia sesión.',
        );

      case 403:
        return ForbiddenException(
          message: message ?? 'No tienes permisos para esta acción.',
        );

      case 404:
        // Detectar tipo de recurso no encontrado
        if (message?.toLowerCase().contains('producto') == true) {
          return ProductNotFoundException(
            message: message ?? 'Producto no encontrado.',
          );
        } else if (message?.toLowerCase().contains('rutina') == true) {
          return RoutineNotFoundException(
            message: message ?? 'Rutina no encontrada.',
          );
        } else if (message?.toLowerCase().contains('orden') == true) {
          return OrderNotFoundException(
            message: message ?? 'Orden no encontrada.',
          );
        }
        return NotFoundException(message: message ?? 'Recurso no encontrado.');

      case 409:
        // Detectar email duplicado
        if (message?.toLowerCase().contains('email') == true &&
            (message?.toLowerCase().contains('existe') == true ||
                message?.toLowerCase().contains('duplicado') == true)) {
          return InvalidDataException(
            message: message ?? 'Este email ya está registrado.',
            code: 'DUPLICATE_EMAIL',
          );
        }
        return ClientException(
          message: message ?? 'Conflicto con el estado actual.',
          statusCode: statusCode,
        );

      case 422:
        // Error de validación
        Map<String, String>? errors;
        if (data != null &&
            data.containsKey('errors') &&
            data['errors'] is Map) {
          errors = (data['errors'] as Map).map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          );
        }
        return ValidationException(
          message: message ?? 'Datos de validación incorrectos.',
          errors: errors,
        );

      case 429:
        return ClientException(
          message: message ?? 'Demasiadas solicitudes. Espera un momento.',
          statusCode: statusCode,
          code: 'RATE_LIMIT',
        );

      case >= 500:
        return ServerException(
          message: message ?? 'Error del servidor. Intenta más tarde.',
        );

      default:
        return UnknownException(
          message: message ?? 'Error desconocido (código: $statusCode).',
        );
    }
  }
}

/// Interceptor de logging detallado (solo desarrollo)
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.d('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    AppLogger.d('🚀 REQUEST: ${options.method} ${options.uri}');
    AppLogger.d('Headers: ${options.headers}');
    if (options.data != null) {
      AppLogger.d('Body: ${options.data}');
    }
    if (options.queryParameters.isNotEmpty) {
      AppLogger.d('Query: ${options.queryParameters}');
    }
    AppLogger.d('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    AppLogger.d('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    AppLogger.d(
      '✅ RESPONSE: ${response.statusCode} ${response.requestOptions.uri}',
    );
    AppLogger.d('Data: ${response.data}');
    AppLogger.d('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.d('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    AppLogger.d(
      '❌ ERROR: ${err.requestOptions.method} ${err.requestOptions.uri}',
    );
    AppLogger.d('Type: ${err.type}');
    AppLogger.d('Message: ${err.message}');
    if (err.response != null) {
      AppLogger.d('Status: ${err.response!.statusCode}');
      AppLogger.d('Data: ${err.response!.data}');
    }
    AppLogger.d('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    handler.next(err);
  }
}
