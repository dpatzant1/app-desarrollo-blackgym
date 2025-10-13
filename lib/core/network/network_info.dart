/// 📡 NETWORK INFO - BLACK GYM
/// 
/// Utilidad para verificar conectividad a internet.
/// Usa connectivity_plus para detectar tipo de conexión.

import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../utils/logger.dart';

/// Información y utilidades de conectividad de red
class NetworkInfo {
  final Connectivity _connectivity;

  NetworkInfo(this._connectivity);

  // ============================================================================
  // 🌐 VERIFICACIÓN DE CONECTIVIDAD
  // ============================================================================

  /// Verificar si hay conexión a internet
  /// 
  /// Retorna `true` si hay WiFi, móvil o ethernet.
  /// Retorna `false` si no hay conexión o es Bluetooth/VPN.
  Future<bool> get isConnected async {
    try {
      final result = await _connectivity.checkConnectivity();
      
      // Verificar si no hay conexión
      if (result == ConnectivityResult.none) {
        AppLogger.w('📡 Sin conexión a internet');
        return false;
      }

      // Verificar si hay al menos una conexión válida
      final hasValidConnection = result == ConnectivityResult.wifi ||
          result == ConnectivityResult.mobile ||
          result == ConnectivityResult.ethernet;

      if (!hasValidConnection) {
        AppLogger.w('📡 Sin conexión válida a internet: ${result.toString()}');
        return false;
      }

      // Verificar conectividad real haciendo ping
      final hasInternet = await _hasRealInternetConnection();
      
      if (hasInternet) {
        AppLogger.i('📡 Conexión a internet activa');
      } else {
        AppLogger.w('📡 Conexión presente pero sin acceso a internet');
      }

      return hasInternet;
    } catch (e) {
      AppLogger.e('Error al verificar conexión: ${e.toString()}');
      return false;
    }
  }

  /// Obtener tipo de conexión actual
  /// 
  /// Retorna: 'wifi', 'mobile', 'ethernet', 'none', o 'unknown'
  Future<String> get connectionType async {
    try {
      final result = await _connectivity.checkConnectivity();

      // Evaluar tipo de conexión
      switch (result) {
        case ConnectivityResult.wifi:
          return 'wifi';
        case ConnectivityResult.mobile:
          return 'mobile';
        case ConnectivityResult.ethernet:
          return 'ethernet';
        case ConnectivityResult.bluetooth:
          return 'bluetooth';
        case ConnectivityResult.vpn:
          return 'vpn';
        case ConnectivityResult.other:
          return 'other';
        case ConnectivityResult.none:
          return 'none';
      }
    } catch (e) {
      AppLogger.e('Error al obtener tipo de conexión: ${e.toString()}');
      return 'unknown';
    }
  }

  /// Stream de cambios de conectividad
  /// 
  /// Escucha cambios en la conexión y notifica.
  /// Útil para mostrar banners de "Sin conexión".
  Stream<bool> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged.asyncMap((result) async {
      // Verificar si hay conexión válida
      if (result == ConnectivityResult.none) return false;

      final hasValidConnection = result == ConnectivityResult.wifi ||
          result == ConnectivityResult.mobile ||
          result == ConnectivityResult.ethernet;

      if (!hasValidConnection) return false;

      // Verificar internet real
      return await _hasRealInternetConnection();
    });
  }

  // ============================================================================
  // 🔍 VERIFICACIÓN REAL DE INTERNET
  // ============================================================================

  /// Verificar acceso real a internet mediante lookup DNS
  /// 
  /// Hace lookup a google.com y api.blackgym.com (backend).
  /// Retorna true si al menos uno responde.
  Future<bool> _hasRealInternetConnection() async {
    try {
      // Intentar lookup DNS a google.com (rápido y confiable)
      final googleResult = await InternetAddress.lookup('google.com')
          .timeout(const Duration(seconds: 5));

      if (googleResult.isNotEmpty && googleResult[0].rawAddress.isNotEmpty) {
        AppLogger.d('✅ Internet verificado (google.com)');
        return true;
      }
    } catch (e) {
      AppLogger.d('⚠️ No se pudo verificar internet con google.com: ${e.toString()}');
    }

    // Fallback: Intentar con otro servidor confiable
    try {
      final cloudflareResult = await InternetAddress.lookup('1.1.1.1')
          .timeout(const Duration(seconds: 5));

      if (cloudflareResult.isNotEmpty && cloudflareResult[0].rawAddress.isNotEmpty) {
        AppLogger.d('✅ Internet verificado (1.1.1.1)');
        return true;
      }
    } catch (e) {
      AppLogger.d('⚠️ No se pudo verificar internet con 1.1.1.1: ${e.toString()}');
    }

    return false;
  }

  /// Verificar si puede alcanzar el backend de Black Gym
  /// 
  /// Más específico que [isConnected].
  /// Útil antes de operaciones críticas.
  Future<bool> canReachBackend() async {
    try {
      // Primero verificar si hay internet
      if (!await isConnected) {
        AppLogger.w('❌ Sin internet, no se puede alcanzar backend');
        return false;
      }

      // Extraer host del API URL
      // Ejemplo: https://api.blackgym.com → api.blackgym.com
      // En desarrollo podría ser localhost o IP local
      final apiUrl = const String.fromEnvironment('API_URL', defaultValue: 'localhost');
      
      // Si es localhost, asumir que está disponible
      if (apiUrl.contains('localhost') || apiUrl.contains('127.0.0.1')) {
        AppLogger.d('🏠 Backend local, asumiendo disponible');
        return true;
      }

      // Extraer host
      final uri = Uri.parse(apiUrl);
      final host = uri.host;

      if (host.isEmpty) {
        AppLogger.w('⚠️ No se pudo extraer host del API URL');
        return true; // Asumir disponible
      }

      // Hacer lookup al backend
      final result = await InternetAddress.lookup(host)
          .timeout(const Duration(seconds: 10));

      final isReachable = result.isNotEmpty && result[0].rawAddress.isNotEmpty;

      if (isReachable) {
        AppLogger.i('✅ Backend alcanzable ($host)');
      } else {
        AppLogger.w('❌ Backend no alcanzable ($host)');
      }

      return isReachable;
    } catch (e) {
      AppLogger.e('Error al verificar backend: ${e.toString()}');
      // En caso de error, asumir que está disponible para no bloquear
      return true;
    }
  }

  // ============================================================================
  // 📊 INFORMACIÓN DETALLADA
  // ============================================================================

  /// Obtener información detallada de conectividad
  /// 
  /// Útil para debugging y mostrar en pantalla de configuración.
  Future<Map<String, dynamic>> getDetailedInfo() async {
    try {
      final result = await _connectivity.checkConnectivity();
      final type = await connectionType;
      final connected = await isConnected;
      final backendReachable = await canReachBackend();

      return {
        'connected': connected,
        'type': type,
        'result': result.toString(),
        'backendReachable': backendReachable,
        'timestamp': DateTime.now().toIso8601String(),
      };
    } catch (e) {
      return {
        'connected': false,
        'type': 'error',
        'error': e.toString(),
        'timestamp': DateTime.now().toIso8601String(),
      };
    }
  }

  /// Obtener ícono según tipo de conexión
  /// 
  /// Para mostrar en UI.
  String getConnectionIcon(String type) {
    switch (type) {
      case 'wifi':
        return '📶';
      case 'mobile':
        return '📱';
      case 'ethernet':
        return '🔌';
      case 'none':
        return '📵';
      default:
        return '❓';
    }
  }

  /// Obtener texto descriptivo según tipo de conexión
  String getConnectionDescription(String type) {
    switch (type) {
      case 'wifi':
        return 'Conectado a WiFi';
      case 'mobile':
        return 'Conectado a Datos Móviles';
      case 'ethernet':
        return 'Conectado por Cable';
      case 'none':
        return 'Sin Conexión';
      case 'bluetooth':
        return 'Bluetooth';
      case 'vpn':
        return 'VPN';
      default:
        return 'Conexión Desconocida';
    }
  }

  // ============================================================================
  // 🚀 MÉTODOS DE CONVENIENCIA
  // ============================================================================

  /// Verificar conexión y lanzar excepción si no hay
  /// 
  /// Útil en servicios antes de hacer requests.
  /// ```dart
  /// await networkInfo.ensureConnected();
  /// // Continuar con request...
  /// ```
  Future<void> ensureConnected() async {
    if (!await isConnected) {
      throw Exception('No hay conexión a internet');
    }
  }

  /// Ejecutar acción solo si hay conexión
  /// 
  /// ```dart
  /// await networkInfo.runIfConnected(() async {
  ///   return await apiClient.getData();
  /// });
  /// ```
  Future<T?> runIfConnected<T>(Future<T> Function() action) async {
    if (await isConnected) {
      return await action();
    }
    AppLogger.w('⚠️ Acción cancelada: sin conexión');
    return null;
  }

  /// Esperar hasta que haya conexión (con timeout)
  /// 
  /// ```dart
  /// final hasConnection = await networkInfo.waitForConnection(
  ///   timeout: Duration(seconds: 30),
  /// );
  /// ```
  Future<bool> waitForConnection({
    Duration timeout = const Duration(seconds: 30),
    Duration checkInterval = const Duration(seconds: 2),
  }) async {
    final endTime = DateTime.now().add(timeout);

    while (DateTime.now().isBefore(endTime)) {
      if (await isConnected) {
        AppLogger.i('✅ Conexión establecida');
        return true;
      }

      AppLogger.d('⏳ Esperando conexión...');
      await Future.delayed(checkInterval);
    }

    AppLogger.w('⏱️ Timeout esperando conexión');
    return false;
  }
}
