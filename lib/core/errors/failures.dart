/// ❌ FAILURES - BLACK GYM
/// 
/// Sistema de failures para representar errores en la capa de dominio.
/// Los failures son objetos inmutables que representan el resultado fallido de una operación.
/// 
/// Patrón: Either<Failure, Success> - Usado en arquitectura limpia

import 'package:equatable/equatable.dart';
import 'exceptions.dart';

/// Clase base abstracta para todos los failures
abstract class Failure extends Equatable {
  final String message;
  final String code;
  final dynamic error;

  const Failure({
    required this.message,
    required this.code,
    this.error,
  });

  @override
  List<Object?> get props => [message, code, error];

  @override
  String toString() => '$runtimeType: $message (Code: $code)';
}

// ============================================================================
// 🌐 FAILURES DE RED Y API
// ============================================================================

/// Failure de servidor (5xx)
class ServerFailure extends Failure {
  const ServerFailure({
    String message = 'Error del servidor. Intenta más tarde.',
    String code = 'SERVER_ERROR',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de cliente (4xx)
class ClientFailure extends Failure {
  final int? statusCode;

  const ClientFailure({
    required super.message,
    this.statusCode,
    String code = 'CLIENT_ERROR',
    super.error,
  }) : super(code: code);

  @override
  List<Object?> get props => [message, code, statusCode, error];
}

/// Failure de conexión
class NetworkFailure extends Failure {
  const NetworkFailure({
    String message = 'No hay conexión a internet.',
    String code = 'NETWORK_ERROR',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de timeout
class TimeoutFailure extends Failure {
  const TimeoutFailure({
    String message = 'La solicitud tardó demasiado tiempo.',
    String code = 'TIMEOUT_ERROR',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure al parsear datos
class ParseFailure extends Failure {
  const ParseFailure({
    String message = 'Error al procesar los datos.',
    String code = 'PARSE_ERROR',
    super.error,
  }) : super(message: message, code: code);
}

// ============================================================================
// 🔐 FAILURES DE AUTENTICACIÓN
// ============================================================================

/// Failure de autenticación - Usuario no autenticado
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({
    String message = 'No estás autenticado. Inicia sesión.',
    String code = 'UNAUTHORIZED',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de token expirado
class TokenExpiredFailure extends Failure {
  const TokenExpiredFailure({
    String message = 'Sesión expirada. Inicia sesión nuevamente.',
    String code = 'TOKEN_EXPIRED',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de credenciales inválidas
class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure({
    String message = 'Credenciales incorrectas.',
    String code = 'INVALID_CREDENTIALS',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de permisos insuficientes
class ForbiddenFailure extends Failure {
  const ForbiddenFailure({
    String message = 'No tienes permisos para esta acción.',
    String code = 'FORBIDDEN',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de email duplicado (registro)
class DuplicateEmailFailure extends Failure {
  const DuplicateEmailFailure({
    String message = 'Este email ya está registrado.',
    String code = 'DUPLICATE_EMAIL',
    super.error,
  }) : super(message: message, code: code);
}

// ============================================================================
// 💾 FAILURES DE ALMACENAMIENTO
// ============================================================================

/// Failure de storage local
class StorageFailure extends Failure {
  const StorageFailure({
    required super.message,
    String code = 'STORAGE_ERROR',
    super.error,
  }) : super(code: code);
}

/// Failure de cache
class CacheFailure extends Failure {
  const CacheFailure({
    String message = 'Error al acceder a los datos en cache.',
    String code = 'CACHE_ERROR',
    super.error,
  }) : super(message: message, code: code);
}

// ============================================================================
// ✅ FAILURES DE VALIDACIÓN
// ============================================================================

/// Failure de validación de formulario
class ValidationFailure extends Failure {
  final Map<String, String>? errors;

  const ValidationFailure({
    required super.message,
    this.errors,
    String code = 'VALIDATION_ERROR',
    super.error,
  }) : super(code: code);

  @override
  List<Object?> get props => [message, code, errors, error];
}

/// Failure de datos inválidos
class InvalidDataFailure extends Failure {
  const InvalidDataFailure({
    required super.message,
    String code = 'INVALID_DATA',
    super.error,
  }) : super(code: code);
}

/// Failure de datos faltantes
class MissingDataFailure extends Failure {
  const MissingDataFailure({
    String message = 'Faltan datos requeridos.',
    String code = 'MISSING_DATA',
    super.error,
  }) : super(message: message, code: code);
}

// ============================================================================
// 🛒 FAILURES DE NEGOCIO - TIENDA
// ============================================================================

/// Failure de producto no encontrado
class ProductNotFoundFailure extends Failure {
  const ProductNotFoundFailure({
    String message = 'Producto no encontrado.',
    String code = 'PRODUCT_NOT_FOUND',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de sin stock
class OutOfStockFailure extends Failure {
  final int? availableStock;

  const OutOfStockFailure({
    String message = 'No hay suficiente stock disponible.',
    this.availableStock,
    String code = 'OUT_OF_STOCK',
    super.error,
  }) : super(message: message, code: code);

  @override
  List<Object?> get props => [message, code, availableStock, error];
}

/// Failure de orden no encontrada
class OrderNotFoundFailure extends Failure {
  const OrderNotFoundFailure({
    String message = 'Orden no encontrada.',
    String code = 'ORDER_NOT_FOUND',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de pago
class PaymentFailure extends Failure {
  const PaymentFailure({
    String message = 'Error al procesar el pago.',
    String code = 'PAYMENT_ERROR',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de carrito vacío
class EmptyCartFailure extends Failure {
  const EmptyCartFailure({
    String message = 'El carrito está vacío.',
    String code = 'EMPTY_CART',
    super.error,
  }) : super(message: message, code: code);
}

// ============================================================================
// 💪 FAILURES DE NEGOCIO - RUTINAS Y PROGRESO
// ============================================================================

/// Failure de rutina no encontrada
class RoutineNotFoundFailure extends Failure {
  const RoutineNotFoundFailure({
    String message = 'Rutina no encontrada.',
    String code = 'ROUTINE_NOT_FOUND',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de generación con IA
class AIGenerationFailure extends Failure {
  const AIGenerationFailure({
    String message = 'Error al generar con IA. Intenta nuevamente.',
    String code = 'AI_GENERATION_ERROR',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de recomendaciones
class RecommendationFailure extends Failure {
  const RecommendationFailure({
    String message = 'Error al generar recomendaciones.',
    String code = 'RECOMMENDATION_ERROR',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de progreso inválido
class InvalidProgressFailure extends Failure {
  const InvalidProgressFailure({
    String message = 'Datos de progreso inválidos.',
    String code = 'INVALID_PROGRESS',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de entrenamiento no encontrado
class WorkoutNotFoundFailure extends Failure {
  const WorkoutNotFoundFailure({
    String message = 'Entrenamiento no encontrado.',
    String code = 'WORKOUT_NOT_FOUND',
    super.error,
  }) : super(message: message, code: code);
}

// ============================================================================
// 📱 FAILURES DE PLATAFORMA
// ============================================================================

/// Failure de permisos
class PermissionFailure extends Failure {
  const PermissionFailure({
    String message = 'Permiso denegado.',
    String code = 'PERMISSION_DENIED',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de plataforma nativa
class PlatformFailure extends Failure {
  const PlatformFailure({
    required super.message,
    String code = 'PLATFORM_ERROR',
    super.error,
  }) : super(code: code);
}

// ============================================================================
// 🔧 FAILURES GENERALES
// ============================================================================

/// Failure de recurso no encontrado
class NotFoundFailure extends Failure {
  const NotFoundFailure({
    String message = 'Recurso no encontrado.',
    String code = 'NOT_FOUND',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure desconocido
class UnknownFailure extends Failure {
  const UnknownFailure({
    String message = 'Ocurrió un error inesperado.',
    String code = 'UNKNOWN_ERROR',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de operación cancelada
class CancelledFailure extends Failure {
  const CancelledFailure({
    String message = 'Operación cancelada.',
    String code = 'CANCELLED',
    super.error,
  }) : super(message: message, code: code);
}

/// Failure de configuración
class ConfigurationFailure extends Failure {
  const ConfigurationFailure({
    required super.message,
    String code = 'CONFIGURATION_ERROR',
    super.error,
  }) : super(code: code);
}

// ============================================================================
// 🛠️ UTILIDADES PARA TRABAJAR CON FAILURES
// ============================================================================

/// Helper para convertir código de error HTTP en Failure apropiado
Failure httpCodeToFailure(int statusCode, {String? message}) {
  switch (statusCode) {
    case 400:
      return ClientFailure(
        message: message ?? 'Solicitud inválida.',
        statusCode: statusCode,
      );
    case 401:
      return const UnauthorizedFailure();
    case 403:
      return const ForbiddenFailure();
    case 404:
      return const NotFoundFailure();
    case 408:
      return const TimeoutFailure();
    case 409:
      return ClientFailure(
        message: message ?? 'Conflicto con el estado actual.',
        statusCode: statusCode,
      );
    case 422:
      return ValidationFailure(
        message: message ?? 'Datos de validación incorrectos.',
      );
    case 429:
      return ClientFailure(
        message: message ?? 'Demasiadas solicitudes. Espera un momento.',
        statusCode: statusCode,
      );
    case >= 500:
      return const ServerFailure();
    default:
      return UnknownFailure(message: message ?? 'Error desconocido (código: $statusCode).');
  }
}

/// Helper para crear failure desde excepción genérica
Failure exceptionToFailure(Exception exception) {
  if (exception is AppException) {
    // Mapear AppException a Failure correspondiente
    return switch (exception.runtimeType) {
      ServerException => ServerFailure(message: exception.message, code: exception.code ?? 'SERVER_ERROR'),
      ClientException => ClientFailure(message: exception.message, code: exception.code ?? 'CLIENT_ERROR'),
      NetworkException => NetworkFailure(message: exception.message),
      TimeoutException => TimeoutFailure(message: exception.message),
      ParseException => ParseFailure(message: exception.message),
      UnauthorizedException => UnauthorizedFailure(message: exception.message),
      TokenExpiredException => TokenExpiredFailure(message: exception.message),
      InvalidCredentialsException => InvalidCredentialsFailure(message: exception.message),
      ForbiddenException => ForbiddenFailure(message: exception.message),
      ValidationException => ValidationFailure(
          message: exception.message,
          errors: (exception as ValidationException).errors,
        ),
      ProductNotFoundException => ProductNotFoundFailure(message: exception.message),
      OutOfStockException => OutOfStockFailure(message: exception.message),
      OrderNotFoundException => OrderNotFoundFailure(message: exception.message),
      RoutineNotFoundException => RoutineNotFoundFailure(message: exception.message),
      AIGenerationException => AIGenerationFailure(message: exception.message),
      RecommendationException => RecommendationFailure(message: exception.message),
      StorageReadException || StorageWriteException || StorageDeleteException => StorageFailure(
          message: exception.message,
        ),
      CacheException => CacheFailure(message: exception.message),
      NotFoundException => NotFoundFailure(message: exception.message),
      _ => UnknownFailure(message: exception.message),
    };
  }
  
  return UnknownFailure(message: exception.toString());
}
