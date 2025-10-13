import 'package:logger/logger.dart';

/// 📝 Logger personalizado para Black Gym
/// Wrapper alrededor del paquete logger con configuración específica
class AppLogger {
  static Logger? _instance;

  /// Obtener instancia del logger
  static Logger get instance {
    _instance ??= Logger(
      printer: PrettyPrinter(
        methodCount: 2, // Número de call stack a mostrar
        errorMethodCount: 8, // Número de call stack en errores
        lineLength: 120, // Ancho de línea
        colors: true, // Colores en terminal
        printEmojis: true, // Emojis para cada nivel
        printTime: true, // Timestamp
      ),
      level: Level.debug, // Nivel mínimo (debug en desarrollo)
    );
    return _instance!;
  }

  /// Logger para producción (menos verbose)
  static Logger get production {
    return Logger(
      printer: SimplePrinter(
        colors: false,
        printTime: true,
      ),
      level: Level.warning, // Solo warnings y errores en producción
    );
  }

  // ============================================================================
  // 🎯 MÉTODOS DE LOGGING
  // ============================================================================

  /// Log de depuración (verbose)
  static void d(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    instance.d(message, error: error, stackTrace: stackTrace);
  }

  /// Log de información
  static void i(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    instance.i(message, error: error, stackTrace: stackTrace);
  }

  /// Log de advertencia
  static void w(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    instance.w(message, error: error, stackTrace: stackTrace);
  }

  /// Log de error
  static void e(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    instance.e(message, error: error, stackTrace: stackTrace);
  }

  /// Log fatal (crítico)
  static void f(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    instance.f(message, error: error, stackTrace: stackTrace);
  }

  // ============================================================================
  // 🎯 MÉTODOS ESPECÍFICOS
  // ============================================================================

  /// Log de API request
  static void apiRequest(String method, String endpoint, {Map<String, dynamic>? data}) {
    d('🌐 API REQUEST: $method $endpoint${data != null ? '\nData: $data' : ''}');
  }

  /// Log de API response
  static void apiResponse(String method, String endpoint, int statusCode, {dynamic data}) {
    final emoji = statusCode >= 200 && statusCode < 300 ? '✅' : '❌';
    d('$emoji API RESPONSE: $method $endpoint [$statusCode]${data != null ? '\nData: $data' : ''}');
  }

  /// Log de API error
  static void apiError(String method, String endpoint, dynamic error) {
    e('❌ API ERROR: $method $endpoint', error);
  }

  /// Log de navegación
  static void navigation(String from, String to) {
    d('🧭 NAVIGATION: $from → $to');
  }

  /// Log de autenticación
  static void auth(String action, {String? userId}) {
    i('🔐 AUTH: $action${userId != null ? ' (User: $userId)' : ''}');
  }

  /// Log de estado de provider
  static void providerState(String providerName, String state) {
    d('🔄 PROVIDER: $providerName → $state');
  }

  /// Log de storage
  static void storage(String action, String key, {dynamic value}) {
    d('💾 STORAGE: $action "$key"${value != null ? ' = $value' : ''}');
  }

  /// Log de cache
  static void cache(String action, String key) {
    d('🗄️ CACHE: $action "$key"');
  }

  /// Log de UI event
  static void uiEvent(String event, {Map<String, dynamic>? data}) {
    d('🎨 UI EVENT: $event${data != null ? '\nData: $data' : ''}');
  }

  /// Log de timer/performance
  static void performance(String operation, Duration duration) {
    final ms = duration.inMilliseconds;
    final emoji = ms < 100 ? '⚡' : ms < 500 ? '⏱️' : '🐌';
    d('$emoji PERFORMANCE: $operation took ${ms}ms');
  }

  /// Log de validación
  static void validation(String field, bool isValid, {String? error}) {
    if (isValid) {
      d('✅ VALIDATION: "$field" is valid');
    } else {
      w('❌ VALIDATION: "$field" failed${error != null ? ' - $error' : ''}');
    }
  }

  /// Log de inicio de feature
  static void featureStart(String featureName) {
    i('🚀 FEATURE START: $featureName');
  }

  /// Log de finalización de feature
  static void featureEnd(String featureName, {bool success = true}) {
    final emoji = success ? '✅' : '❌';
    i('$emoji FEATURE END: $featureName');
  }

  // ============================================================================
  // 🔧 UTILIDADES
  // ============================================================================

  /// Limpiar logs (solo en desarrollo)
  static void clear() {
    // Logger no tiene método clear, pero podemos reiniciar la instancia
    _instance = null;
  }

  /// Configurar nivel de logging
  static void setLevel(Level level) {
    _instance = Logger(
      printer: PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        printTime: true,
      ),
      level: level,
    );
  }
}

/// 📊 Timer para medir performance
class PerformanceTimer {
  final String operation;
  final DateTime _startTime;

  PerformanceTimer(this.operation) : _startTime = DateTime.now() {
    AppLogger.d('⏱️ TIMER START: $operation');
  }

  /// Detener timer y logear resultado
  void stop() {
    final duration = DateTime.now().difference(_startTime);
    AppLogger.performance(operation, duration);
  }
}

/// Extensión para usar timer fácilmente
extension PerformanceExtension on String {
  /// Crear timer de performance
  PerformanceTimer startTimer() {
    return PerformanceTimer(this);
  }
}
