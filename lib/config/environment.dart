/// Configuración de entorno para la aplicación Black Gym
/// 
/// Este archivo maneja:
/// - URLs de API para desarrollo y producción
/// - Flags de features (activar/desactivar funcionalidades)
/// - Configuraciones específicas por entorno
/// - Modo de debug y producción

import 'constants.dart';

/// Enum para definir los entornos disponibles
enum Environment {
  development,
  production,
}

/// Clase principal de configuración de entorno
class AppEnvironment {
  // Prevenir instanciación
  AppEnvironment._();

  /// Entorno actual de la aplicación
  /// 
  /// IMPORTANTE: Cambiar a [Environment.production] antes de hacer el build de release
  static const Environment _currentEnvironment = Environment.development;

  /// Obtener el entorno actual
  static Environment get currentEnvironment => _currentEnvironment;

  /// Verificar si estamos en desarrollo
  static bool get isDevelopment => _currentEnvironment == Environment.development;

  /// Verificar si estamos en producción
  static bool get isProduction => _currentEnvironment == Environment.production;

  // ============================================================================
  // CONFIGURACIÓN DE API
  // ============================================================================

  /// URL base de la API según el entorno
  static String get apiBaseUrl {
    switch (_currentEnvironment) {
      case Environment.development:
        return AppConstants.apiBaseUrlDev;
      case Environment.production:
        return AppConstants.apiBaseUrlProd;
    }
  }

  /// URL completa de la API (base + versión)
  static String get apiUrl => apiBaseUrl + AppConstants.apiVersion;

  /// Timeout de conexión según entorno
  static Duration get connectionTimeout {
    return isDevelopment
        ? const Duration(seconds: 45) // Más tiempo en dev para debugging
        : AppConstants.connectionTimeout;
  }

  // ============================================================================
  // FEATURE FLAGS (Activar/Desactivar Funcionalidades)
  // ============================================================================

  /// Flag: Habilitar módulo de tienda (e-commerce)
  static const bool enableShop = true;

  /// Flag: Habilitar generación de rutinas con IA
  static const bool enableAIRoutines = true;

  /// Flag: Habilitar módulo de progreso y entrenamientos
  static const bool enableProgress = true;

  /// Flag: Habilitar recomendaciones con IA
  static const bool enableAIRecommendations = true;

  /// Flag: Habilitar notificaciones locales
  static const bool enableNotifications = false; // Implementar en fase posterior

  /// Flag: Habilitar analytics
  static const bool enableAnalytics = false; // Opcional para fase posterior

  /// Flag: Habilitar crash reporting (Sentry/Crashlytics)
  static const bool enableCrashReporting = false; // Para producción

  /// Flag: Habilitar logging detallado
  static bool get enableDetailedLogging => isDevelopment;

  /// Flag: Habilitar modo debug de red (logs de requests/responses)
  static bool get enableNetworkDebug => isDevelopment;

  /// Flag: Habilitar persistencia de carrito
  static const bool enableCartPersistence = true;

  /// Flag: Habilitar cache de imágenes
  static const bool enableImageCache = true;

  /// Flag: Habilitar modo offline (cache de datos)
  static const bool enableOfflineMode = true;

  // ============================================================================
  // CONFIGURACIÓN DE DESARROLLO
  // ============================================================================

  /// Mostrar banners de debug en la app
  static bool get showDebugBanner => isDevelopment;

  /// Habilitar botones de testing en la UI (para desarrollo)
  static bool get showTestButtons => isDevelopment;

  /// Usar datos mock en lugar de API real (para testing sin backend)
  static const bool useMockData = false;

  /// Auto-login en desarrollo (email y password de prueba)
  static const bool autoLoginInDev = false;
  static const String devEmail = 'test@blackgym.com';
  static const String devPassword = 'test123';

  // ============================================================================
  // CONFIGURACIÓN DE PRODUCCIÓN
  // ============================================================================

  /// Habilitar verificación de SSL en producción
  static bool get enableSSLPinning => isProduction;

  /// Habilitar ofuscación de logs sensibles
  static bool get obfuscateLogs => isProduction;

  /// Deshabilitar prints en producción
  static bool get disablePrints => isProduction;

  // ============================================================================
  // CONFIGURACIÓN DE TIMEOUTS
  // ============================================================================

  /// Timeout para operaciones normales
  static Duration get defaultTimeout => AppConstants.receiveTimeout;

  /// Timeout extendido para operaciones de IA
  static Duration get aiTimeout => AppConstants.aiOperationTimeout;

  /// Timeout para carga de imágenes
  static const Duration imageTimeout = Duration(seconds: 15);

  // ============================================================================
  // LÍMITES Y CONFIGURACIONES
  // ============================================================================

  /// Tamaño máximo de cache de imágenes (en MB)
  static int get maxImageCacheSize => isDevelopment ? 100 : 200;

  /// Número de reintentos para requests fallidos
  static int get maxRetries => isDevelopment ? 2 : 3;

  /// Delay entre reintentos (en segundos)
  static int get retryDelay => isDevelopment ? 2 : 3;

  /// Duración del splash screen (en segundos)
  static int get splashDuration => isDevelopment ? 1 : 2;

  // ============================================================================
  // CONFIGURACIÓN DE LOGS
  // ============================================================================

  /// Nivel de logging según entorno
  /// development: VERBOSE (todos los logs)
  /// production: WARNING (solo warnings y errors)
  static LogLevel get logLevel {
    return isDevelopment ? LogLevel.verbose : LogLevel.warning;
  }

  /// Habilitar logs de red (HTTP requests/responses)
  static bool get enableHttpLogging => isDevelopment;

  /// Habilitar logs de navegación
  static bool get enableNavigationLogging => isDevelopment;

  /// Habilitar logs de state management
  static bool get enableStateLogging => isDevelopment;

  // ============================================================================
  // URLS Y RECURSOS EXTERNOS
  // ============================================================================

  /// URL de política de privacidad
  static const String privacyPolicyUrl = 'https://blackgym.com/privacy';

  /// URL de términos y condiciones
  static const String termsUrl = 'https://blackgym.com/terms';

  /// Email de soporte
  static const String supportEmail = 'soporte@blackgym.com';

  /// Teléfono de contacto
  static const String supportPhone = '+52 123 456 7890';

  // ============================================================================
  // CONFIGURACIÓN DE FEATURES POR MÓDULO
  // ============================================================================

  /// Configuración del módulo de tienda
  static const ShopConfig shopConfig = ShopConfig(
    enableSearch: true,
    enableFilters: true,
    enableWishlist: false, // Implementar en fase posterior
    enableProductReviews: false, // Implementar en fase posterior
    maxCartItems: 50,
  );

  /// Configuración del módulo de rutinas
  static const RoutinesConfig routinesConfig = RoutinesConfig(
    enableAIGeneration: true,
    enableManualCreation: true,
    enableSharing: false, // Implementar en fase posterior
    maxRoutinesPerUser: 20,
  );

  /// Configuración del módulo de progreso
  static const ProgressConfig progressConfig = ProgressConfig(
    enablePhotos: false, // Implementar en fase posterior
    enableBodyMeasurements: true,
    enableWorkoutTracking: true,
    enableGoals: false, // Implementar en fase posterior
  );

  // ============================================================================
  // MÉTODOS HELPER
  // ============================================================================

  /// Obtener información del entorno actual (para debugging)
  static Map<String, dynamic> getEnvironmentInfo() {
    return {
      'environment': _currentEnvironment.name,
      'apiBaseUrl': apiBaseUrl,
      'apiUrl': apiUrl,
      'isDevelopment': isDevelopment,
      'isProduction': isProduction,
      'enableDetailedLogging': enableDetailedLogging,
      'enableNetworkDebug': enableNetworkDebug,
      'logLevel': logLevel.name,
    };
  }

  /// Imprimir configuración del entorno (solo en desarrollo)
  static void printEnvironmentConfig() {
    if (isDevelopment) {
      print('╔════════════════════════════════════════════════════════════╗');
      print('║           BLACK GYM - CONFIGURACIÓN DE ENTORNO            ║');
      print('╠════════════════════════════════════════════════════════════╣');
      print('║ Entorno: ${_currentEnvironment.name.toUpperCase().padRight(48)}║');
      print('║ API URL: ${apiUrl.padRight(48)}║');
      print('║ Debug Logging: ${(enableDetailedLogging ? 'HABILITADO' : 'DESHABILITADO').padRight(41)}║');
      print('║ Network Debug: ${(enableNetworkDebug ? 'HABILITADO' : 'DESHABILITADO').padRight(41)}║');
      print('╚════════════════════════════════════════════════════════════╝');
    }
  }
}

// ============================================================================
// ENUMS Y CLASES DE CONFIGURACIÓN
// ============================================================================

/// Niveles de logging
enum LogLevel {
  verbose, // Todos los logs (desarrollo)
  debug, // Logs de debug
  info, // Información general
  warning, // Advertencias
  error, // Solo errores
}

/// Configuración del módulo de tienda
class ShopConfig {
  final bool enableSearch;
  final bool enableFilters;
  final bool enableWishlist;
  final bool enableProductReviews;
  final int maxCartItems;

  const ShopConfig({
    required this.enableSearch,
    required this.enableFilters,
    required this.enableWishlist,
    required this.enableProductReviews,
    required this.maxCartItems,
  });
}

/// Configuración del módulo de rutinas
class RoutinesConfig {
  final bool enableAIGeneration;
  final bool enableManualCreation;
  final bool enableSharing;
  final int maxRoutinesPerUser;

  const RoutinesConfig({
    required this.enableAIGeneration,
    required this.enableManualCreation,
    required this.enableSharing,
    required this.maxRoutinesPerUser,
  });
}

/// Configuración del módulo de progreso
class ProgressConfig {
  final bool enablePhotos;
  final bool enableBodyMeasurements;
  final bool enableWorkoutTracking;
  final bool enableGoals;

  const ProgressConfig({
    required this.enablePhotos,
    required this.enableBodyMeasurements,
    required this.enableWorkoutTracking,
    required this.enableGoals,
  });
}
