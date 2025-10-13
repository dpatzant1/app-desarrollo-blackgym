/// 🌐 API CLIENT - BLACK GYM
/// 
/// Cliente HTTP centralizado usando Dio.
/// Incluye:
/// - Configuración de timeouts
/// - Interceptores (auth, logging, errors)
/// - Métodos helper para requests
/// - Manejo automático de errores

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../config/environment.dart';
import '../../config/constants.dart';
import '../utils/logger.dart';
import '../errors/error_handler.dart';
import '../errors/exceptions.dart';
import 'api_interceptor.dart';
import 'network_info.dart';

/// Cliente API principal de la aplicación
class ApiClient {
  late final Dio _dio;
  final FlutterSecureStorage _secureStorage;
  final NetworkInfo _networkInfo;

  /// Instancia singleton
  static ApiClient? _instance;

  /// Constructor privado para singleton
  ApiClient._({
    required FlutterSecureStorage secureStorage,
    required NetworkInfo networkInfo,
  })  : _secureStorage = secureStorage,
        _networkInfo = networkInfo {
    _dio = Dio(_getBaseOptions());
    _setupInterceptors();
  }

  /// Obtener instancia del ApiClient (singleton)
  factory ApiClient.instance({
    FlutterSecureStorage? secureStorage,
    NetworkInfo? networkInfo,
  }) {
    _instance ??= ApiClient._(
      secureStorage: secureStorage ?? const FlutterSecureStorage(),
      networkInfo: networkInfo ?? NetworkInfo(Connectivity()),
    );
    return _instance!;
  }

  /// Resetear instancia (útil para testing)
  static void resetInstance() {
    _instance = null;
  }

  // ============================================================================
  // ⚙️ CONFIGURACIÓN
  // ============================================================================

  /// Opciones base de Dio
  BaseOptions _getBaseOptions() {
    return BaseOptions(
      baseUrl: AppEnvironment.apiUrl,
      connectTimeout: AppEnvironment.connectionTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      sendTimeout: AppConstants.sendTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      validateStatus: (status) {
        // Considerar 2xx y 3xx como exitosos
        return status != null && status < 400;
      },
      followRedirects: true,
      maxRedirects: 3,
    );
  }

  /// Configurar interceptores
  void _setupInterceptors() {
    _dio.interceptors.clear();

    // 1. Interceptor principal (auth + error handling)
    _dio.interceptors.add(ApiInterceptor(_secureStorage));

    // 2. Interceptor de logging detallado (solo en desarrollo)
    if (AppEnvironment.enableNetworkDebug) {
      _dio.interceptors.add(LoggingInterceptor());
    }

    AppLogger.i('✅ ApiClient configurado con ${_dio.interceptors.length} interceptores');
  }

  /// Actualizar token JWT
  /// 
  /// Llamar después de login/registro exitoso.
  Future<void> setToken(String token) async {
    await _secureStorage.write(key: 'jwt_token', value: token);
    AppLogger.i('🔑 Token JWT guardado');
  }

  /// Eliminar token JWT
  /// 
  /// Llamar al hacer logout.
  Future<void> clearToken() async {
    await _secureStorage.delete(key: 'jwt_token');
    AppLogger.i('🔓 Token JWT eliminado');
  }

  /// Obtener token actual
  Future<String?> getToken() async {
    return await _secureStorage.read(key: 'jwt_token');
  }

  /// Verificar si hay token guardado
  Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  // ============================================================================
  // 📡 MÉTODOS HTTP
  // ============================================================================

  /// GET request
  /// 
  /// ```dart
  /// final response = await apiClient.get('/productos');
  /// final productos = response.data['data'];
  /// ```
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    bool checkConnection = true,
  }) async {
    // Verificar conexión si está habilitado
    if (checkConnection && !await _networkInfo.isConnected) {
      throw const NetworkException();
    }

    try {
      final response = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      throw ErrorHandler.handleError(e);
    }
  }

  /// POST request
  /// 
  /// ```dart
  /// final response = await apiClient.post(
  ///   '/usuarios/login',
  ///   data: {'email': email, 'password': password},
  /// );
  /// ```
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    bool checkConnection = true,
  }) async {
    // Verificar conexión
    if (checkConnection && !await _networkInfo.isConnected) {
      throw const NetworkException();
    }

    try {
      final response = await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      throw ErrorHandler.handleError(e);
    }
  }

  /// PUT request
  /// 
  /// ```dart
  /// final response = await apiClient.put(
  ///   '/usuarios/perfil',
  ///   data: {'nombre': nuevoNombre},
  /// );
  /// ```
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    bool checkConnection = true,
  }) async {
    if (checkConnection && !await _networkInfo.isConnected) {
      throw const NetworkException();
    }

    try {
      final response = await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      throw ErrorHandler.handleError(e);
    }
  }

  /// DELETE request
  /// 
  /// ```dart
  /// final response = await apiClient.delete('/rutinas/$id');
  /// ```
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    bool checkConnection = true,
  }) async {
    if (checkConnection && !await _networkInfo.isConnected) {
      throw const NetworkException();
    }

    try {
      final response = await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } catch (e) {
      throw ErrorHandler.handleError(e);
    }
  }

  /// PATCH request
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    bool checkConnection = true,
  }) async {
    if (checkConnection && !await _networkInfo.isConnected) {
      throw const NetworkException();
    }

    try {
      final response = await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      throw ErrorHandler.handleError(e);
    }
  }

  // ============================================================================
  // 🎯 MÉTODOS ESPECÍFICOS PARA BLACK GYM
  // ============================================================================

  /// POST request con timeout extendido para operaciones de IA
  /// 
  /// Usado en generación de rutinas y recomendaciones.
  Future<Response<T>> postAI<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    AppLogger.i('🤖 Iniciando operación de IA: $path');

    final options = Options(
      receiveTimeout: AppEnvironment.aiTimeout,
      sendTimeout: AppConstants.sendTimeout,
    );

    return await post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  /// GET con reintentos automáticos
  /// 
  /// Útil para requests importantes que pueden fallar temporalmente.
  Future<Response<T>> getWithRetry<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    int maxRetries = 3,
    Duration retryDelay = const Duration(seconds: 2),
  }) async {
    int attempts = 0;
    Exception? lastError;

    while (attempts < maxRetries) {
      try {
        attempts++;
        AppLogger.d('🔄 Intento $attempts/$maxRetries para GET $path');

        final response = await get<T>(path, queryParameters: queryParameters);
        return response;
      } catch (e) {
        lastError = e as Exception;
        AppLogger.w('⚠️ Intento $attempts falló: ${e.toString()}');

        if (attempts >= maxRetries) {
          AppLogger.e('❌ Todos los intentos fallaron para GET $path');
          break;
        }

        // Esperar antes del siguiente intento
        await Future.delayed(retryDelay);
      }
    }

    // Si llegamos aquí, todos los intentos fallaron
    throw lastError ?? Exception('Error desconocido en getWithRetry');
  }

  // ============================================================================
  // 🔧 UTILIDADES
  // ============================================================================

  /// Descargar archivo con progreso
  Future<Response> downloadFile(
    String urlPath,
    String savePath, {
    ProgressCallback? onReceiveProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.download(
        urlPath,
        savePath,
        onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,
      );
    } catch (e) {
      throw ErrorHandler.handleError(e);
    }
  }

  /// Cancelar todas las peticiones pendientes
  void cancelAllRequests() {
    _dio.close(force: true);
    AppLogger.w('🛑 Todas las peticiones canceladas');
  }

  /// Obtener información de configuración actual
  Future<Map<String, dynamic>> getClientInfo() async {
    final token = await _secureStorage.read(key: 'jwt_token');
    return {
      'baseUrl': _dio.options.baseUrl,
      'connectTimeout': _dio.options.connectTimeout?.inSeconds,
      'receiveTimeout': _dio.options.receiveTimeout?.inSeconds,
      'interceptors': _dio.interceptors.length,
      'hasToken': token != null,
    };
  }

  /// Verificar salud del servidor
  /// 
  /// Llamar al endpoint /health
  Future<bool> checkServerHealth() async {
    try {
      final response = await get(
        '/health',
        options: Options(
          receiveTimeout: const Duration(seconds: 10),
        ),
        checkConnection: false, // No verificar conexión para este endpoint
      );

      if (response.statusCode == 200 && response.data is Map) {
        final data = response.data as Map<String, dynamic>;
        final isHealthy = data['success'] == true &&
            data['data']?['database']?['connected'] == true;

        if (isHealthy) {
          AppLogger.i('✅ Servidor saludable');
        } else {
          AppLogger.w('⚠️ Servidor con problemas');
        }

        return isHealthy;
      }

      return false;
    } catch (e) {
      AppLogger.e('❌ Error verificando salud del servidor: ${e.toString()}');
      return false;
    }
  }
}
