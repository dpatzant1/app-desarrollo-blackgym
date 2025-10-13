/// 🚨 EXCEPCIONES PERSONALIZADAS - BLACK GYM
/// 
/// Sistema de excepciones personalizadas para la app.
/// Todas las excepciones heredan de AppException para manejo centralizado.

/// Excepción base de la aplicación
class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  const AppException({
    required this.message,
    this.code,
    this.originalError,
  });

  @override
  String toString() => 'AppException: $message${code != null ? ' (Code: $code)' : ''}';
}

// ============================================================================
// 🌐 EXCEPCIONES DE RED Y API
// ============================================================================

/// Excepción de servidor (5xx)
class ServerException extends AppException {
  const ServerException({
    required super.message,
    super.code = 'SERVER_ERROR',
    super.originalError,
  });
}

/// Excepción de cliente (4xx)
class ClientException extends AppException {
  final int? statusCode;

  const ClientException({
    required super.message,
    this.statusCode,
    super.code = 'CLIENT_ERROR',
    super.originalError,
  });
}

/// Error de conexión a internet
class NetworkException extends AppException {
  const NetworkException({
    String message = 'No hay conexión a internet. Verifica tu conexión y vuelve a intentar.',
    super.code = 'NETWORK_ERROR',
    super.originalError,
  }) : super(message: message);
}

/// Error de timeout en request
class TimeoutException extends AppException {
  const TimeoutException({
    String message = 'La solicitud tardó demasiado tiempo. Intenta nuevamente.',
    super.code = 'TIMEOUT_ERROR',
    super.originalError,
  }) : super(message: message);
}

/// Error al parsear respuesta del servidor
class ParseException extends AppException {
  const ParseException({
    String message = 'Error al procesar la respuesta del servidor.',
    super.code = 'PARSE_ERROR',
    super.originalError,
  }) : super(message: message);
}

// ============================================================================
// 🔐 EXCEPCIONES DE AUTENTICACIÓN
// ============================================================================

/// Usuario no autenticado
class UnauthorizedException extends AppException {
  const UnauthorizedException({
    String message = 'No estás autenticado. Por favor inicia sesión.',
    super.code = 'UNAUTHORIZED',
    super.originalError,
  }) : super(message: message);
}

/// Token JWT expirado o inválido
class TokenExpiredException extends AppException {
  const TokenExpiredException({
    String message = 'Tu sesión ha expirado. Por favor inicia sesión nuevamente.',
    super.code = 'TOKEN_EXPIRED',
    super.originalError,
  }) : super(message: message);
}

/// Credenciales inválidas
class InvalidCredentialsException extends AppException {
  const InvalidCredentialsException({
    String message = 'Credenciales incorrectas. Verifica tu email y contraseña.',
    super.code = 'INVALID_CREDENTIALS',
    super.originalError,
  }) : super(message: message);
}

/// Usuario sin permisos
class ForbiddenException extends AppException {
  const ForbiddenException({
    String message = 'No tienes permisos para realizar esta acción.',
    super.code = 'FORBIDDEN',
    super.originalError,
  }) : super(message: message);
}

// ============================================================================
// 💾 EXCEPCIONES DE ALMACENAMIENTO
// ============================================================================

/// Error al leer del storage local
class StorageReadException extends AppException {
  const StorageReadException({
    String message = 'Error al leer los datos guardados.',
    super.code = 'STORAGE_READ_ERROR',
    super.originalError,
  }) : super(message: message);
}

/// Error al escribir en storage local
class StorageWriteException extends AppException {
  const StorageWriteException({
    String message = 'Error al guardar los datos localmente.',
    super.code = 'STORAGE_WRITE_ERROR',
    super.originalError,
  }) : super(message: message);
}

/// Error al borrar del storage
class StorageDeleteException extends AppException {
  const StorageDeleteException({
    String message = 'Error al eliminar los datos guardados.',
    super.code = 'STORAGE_DELETE_ERROR',
    super.originalError,
  }) : super(message: message);
}

/// Error de cache
class CacheException extends AppException {
  const CacheException({
    String message = 'Error al acceder a los datos en cache.',
    super.code = 'CACHE_ERROR',
    super.originalError,
  }) : super(message: message);
}

// ============================================================================
// ✅ EXCEPCIONES DE VALIDACIÓN
// ============================================================================

/// Error de validación de formulario
class ValidationException extends AppException {
  final Map<String, String>? errors;

  const ValidationException({
    required super.message,
    this.errors,
    super.code = 'VALIDATION_ERROR',
    super.originalError,
  });
}

/// Datos inválidos
class InvalidDataException extends AppException {
  const InvalidDataException({
    required super.message,
    super.code = 'INVALID_DATA',
    super.originalError,
  });
}

/// Datos requeridos faltantes
class MissingDataException extends AppException {
  const MissingDataException({
    String message = 'Faltan datos requeridos.',
    super.code = 'MISSING_DATA',
    super.originalError,
  }) : super(message: message);
}

// ============================================================================
// 🛒 EXCEPCIONES DE NEGOCIO - TIENDA
// ============================================================================

/// Producto no encontrado
class ProductNotFoundException extends AppException {
  const ProductNotFoundException({
    String message = 'Producto no encontrado.',
    super.code = 'PRODUCT_NOT_FOUND',
    super.originalError,
  }) : super(message: message);
}

/// Sin stock disponible
class OutOfStockException extends AppException {
  final int? availableStock;

  const OutOfStockException({
    String message = 'No hay suficiente stock disponible.',
    this.availableStock,
    super.code = 'OUT_OF_STOCK',
    super.originalError,
  }) : super(message: message);
}

/// Orden no encontrada
class OrderNotFoundException extends AppException {
  const OrderNotFoundException({
    String message = 'Orden no encontrada.',
    super.code = 'ORDER_NOT_FOUND',
    super.originalError,
  }) : super(message: message);
}

/// Error al procesar pago
class PaymentException extends AppException {
  const PaymentException({
    String message = 'Error al procesar el pago.',
    super.code = 'PAYMENT_ERROR',
    super.originalError,
  }) : super(message: message);
}

// ============================================================================
// 💪 EXCEPCIONES DE NEGOCIO - RUTINAS Y PROGRESO
// ============================================================================

/// Rutina no encontrada
class RoutineNotFoundException extends AppException {
  const RoutineNotFoundException({
    String message = 'Rutina no encontrada.',
    super.code = 'ROUTINE_NOT_FOUND',
    super.originalError,
  }) : super(message: message);
}

/// Error al generar rutina con IA
class AIGenerationException extends AppException {
  const AIGenerationException({
    String message = 'Error al generar la rutina con IA. Intenta nuevamente.',
    super.code = 'AI_GENERATION_ERROR',
    super.originalError,
  }) : super(message: message);
}

/// Error al generar recomendaciones con IA
class RecommendationException extends AppException {
  const RecommendationException({
    String message = 'Error al generar recomendaciones. Intenta nuevamente.',
    super.code = 'RECOMMENDATION_ERROR',
    super.originalError,
  }) : super(message: message);
}

/// Registro de progreso inválido
class InvalidProgressException extends AppException {
  const InvalidProgressException({
    String message = 'Datos de progreso inválidos.',
    super.code = 'INVALID_PROGRESS',
    super.originalError,
  }) : super(message: message);
}

// ============================================================================
// 📱 EXCEPCIONES DE PLATAFORMA
// ============================================================================

/// Error de permisos en el dispositivo
class PermissionException extends AppException {
  const PermissionException({
    String message = 'Permiso denegado. Verifica los permisos de la app.',
    super.code = 'PERMISSION_DENIED',
    super.originalError,
  }) : super(message: message);
}

/// Error de plataforma nativa
class PlatformException extends AppException {
  const PlatformException({
    required super.message,
    super.code = 'PLATFORM_ERROR',
    super.originalError,
  });
}

// ============================================================================
// 🔧 EXCEPCIONES GENERALES
// ============================================================================

/// Recurso no encontrado
class NotFoundException extends AppException {
  const NotFoundException({
    String message = 'Recurso no encontrado.',
    super.code = 'NOT_FOUND',
    super.originalError,
  }) : super(message: message);
}

/// Error desconocido
class UnknownException extends AppException {
  const UnknownException({
    String message = 'Ocurrió un error inesperado. Intenta nuevamente.',
    super.code = 'UNKNOWN_ERROR',
    super.originalError,
  }) : super(message: message);
}

/// Operación cancelada por el usuario
class CancelledException extends AppException {
  const CancelledException({
    String message = 'Operación cancelada.',
    super.code = 'CANCELLED',
    super.originalError,
  }) : super(message: message);
}

/// Error de configuración de la app
class ConfigurationException extends AppException {
  const ConfigurationException({
    required super.message,
    super.code = 'CONFIGURATION_ERROR',
    super.originalError,
  });
}
