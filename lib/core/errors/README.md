# 🛡️ Sistema de Manejo de Errores - Black Gym

Sistema robusto y completo para manejo de errores en la aplicación Flutter.

## 📁 Estructura

```
lib/core/errors/
├── exceptions.dart       # Excepciones personalizadas (throw)
├── failures.dart        # Failures inmutables (return)
└── error_handler.dart   # Handler central de errores
```

---

## 🎯 Arquitectura

### Patrón de Diseño

**Exceptions** → capturadas → **ErrorHandler** → convertidas a → **Failures** → retornadas

- **Exceptions**: Se lanzan (`throw`) cuando ocurre un error
- **Failures**: Se retornan como resultado fallido (arquitectura limpia)
- **ErrorHandler**: Convierte exceptions en failures y proporciona utilidades

---

## 📝 Uso

### 1. Lanzar Excepciones

```dart
// En servicios, repositorios, o lógica de negocio
if (response.statusCode == 404) {
  throw ProductNotFoundException();
}

if (email.isEmpty) {
  throw ValidationException(
    message: 'Email requerido',
    errors: {'email': 'El email no puede estar vacío'},
  );
}

if (stock < cantidad) {
  throw OutOfStockException(
    availableStock: stock,
  );
}
```

### 2. Capturar y Convertir a Failures

```dart
// En servicios o repositorios
Future<List<Producto>> getProductos() async {
  try {
    final response = await dio.get('/productos');
    return response.data.map((json) => Producto.fromJson(json)).toList();
  } catch (e, stackTrace) {
    // Convertir cualquier error a Failure
    final failure = ErrorHandler.handleError(e, stackTrace: stackTrace);
    throw failure; // O retornar Either<Failure, List<Producto>>
  }
}
```

### 3. Manejo en Providers/BLoC

```dart
class ProductosProvider extends ChangeNotifier {
  Future<void> loadProductos() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      _productos = await productosService.getProductos();
      _failure = null;
    } catch (e) {
      _failure = ErrorHandler.handleError(e);
      AppLogger.e('Error cargando productos', error: _failure);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
```

### 4. Mostrar Errores al Usuario

```dart
// En widgets
if (provider.failure != null) {
  // Opción 1: Snackbar
  ErrorHandler.showError(context, provider.failure!);
  
  // Opción 2: Dialog con retry
  ErrorHandler.showErrorDialog(
    context,
    provider.failure!,
    onRetry: () => provider.loadProductos(),
  );
}

// Mensaje amigable
final message = ErrorHandler.getUserFriendlyMessage(failure);
Text(message);
```

### 5. Ejecutar con Handler Automático

```dart
// Wrapper que captura automáticamente
final productos = await ErrorHandler.executeWithHandler(
  () async => await productosService.getProductos(),
  defaultValue: [], // Valor por defecto si falla
);

// Con rethrow para propagarlo
final result = await ErrorHandler.executeWithHandler(
  () async => await apiClient.post('/ordenes', data: orden),
  rethrow: true, // Re-lanza el failure
);
```

---

## 🏷️ Tipos de Excepciones

### 🌐 Red y API

| Excepción | Uso | Código |
|-----------|-----|--------|
| `ServerException` | Error 5xx del servidor | `SERVER_ERROR` |
| `ClientException` | Error 4xx del cliente | `CLIENT_ERROR` |
| `NetworkException` | Sin conexión a internet | `NETWORK_ERROR` |
| `TimeoutException` | Request tardó mucho | `TIMEOUT_ERROR` |
| `ParseException` | Error al parsear respuesta | `PARSE_ERROR` |

### 🔐 Autenticación

| Excepción | Uso | Código |
|-----------|-----|--------|
| `UnauthorizedException` | No autenticado (401) | `UNAUTHORIZED` |
| `TokenExpiredException` | JWT expirado | `TOKEN_EXPIRED` |
| `InvalidCredentialsException` | Credenciales incorrectas | `INVALID_CREDENTIALS` |
| `ForbiddenException` | Sin permisos (403) | `FORBIDDEN` |

### ✅ Validación

| Excepción | Uso | Código |
|-----------|-----|--------|
| `ValidationException` | Validación de formulario | `VALIDATION_ERROR` |
| `InvalidDataException` | Datos inválidos | `INVALID_DATA` |
| `MissingDataException` | Datos requeridos faltantes | `MISSING_DATA` |

### 🛒 Tienda

| Excepción | Uso | Código |
|-----------|-----|--------|
| `ProductNotFoundException` | Producto no existe | `PRODUCT_NOT_FOUND` |
| `OutOfStockException` | Sin stock disponible | `OUT_OF_STOCK` |
| `OrderNotFoundException` | Orden no existe | `ORDER_NOT_FOUND` |
| `PaymentException` | Error en pago | `PAYMENT_ERROR` |

### 💪 Rutinas y Progreso

| Excepción | Uso | Código |
|-----------|-----|--------|
| `RoutineNotFoundException` | Rutina no existe | `ROUTINE_NOT_FOUND` |
| `AIGenerationException` | Error al generar con IA | `AI_GENERATION_ERROR` |
| `RecommendationException` | Error en recomendaciones | `RECOMMENDATION_ERROR` |
| `InvalidProgressException` | Progreso inválido | `INVALID_PROGRESS` |

### 💾 Storage

| Excepción | Uso | Código |
|-----------|-----|--------|
| `StorageReadException` | Error al leer storage | `STORAGE_READ_ERROR` |
| `StorageWriteException` | Error al escribir | `STORAGE_WRITE_ERROR` |
| `CacheException` | Error en cache | `CACHE_ERROR` |

---

## 🎯 Tipos de Failures

Cada excepción tiene su failure correspondiente. Los failures son inmutables y se usan para retornar errores.

```dart
// Ejemplo: Usar Either de dartz (opcional)
import 'package:dartz/dartz.dart';

Future<Either<Failure, List<Producto>>> getProductos() async {
  try {
    final response = await dio.get('/productos');
    final productos = parseProductos(response.data);
    return Right(productos); // Éxito
  } catch (e) {
    final failure = ErrorHandler.handleError(e);
    return Left(failure); // Fallo
  }
}

// Uso
final result = await productosRepo.getProductos();
result.fold(
  (failure) => print('Error: ${failure.message}'),
  (productos) => print('Éxito: ${productos.length} productos'),
);
```

---

## 🛠️ ErrorHandler - Utilidades

### Conversión Automática

```dart
// Convierte cualquier error a Failure
try {
  // código
} catch (e, stackTrace) {
  final failure = ErrorHandler.handleError(e, stackTrace: stackTrace);
  // failure es del tipo apropiado (NetworkFailure, ServerFailure, etc.)
}
```

### Verificación de Tipo de Error

```dart
// ¿Es error de red?
if (ErrorHandler.isNetworkError(error)) {
  // Mostrar mensaje de sin conexión
}

// ¿Es error de auth?
if (ErrorHandler.isAuthError(error)) {
  // Navegar a login
}

// ¿Es recuperable? (puede reintentar)
if (ErrorHandler.isRecoverable(failure)) {
  // Mostrar botón de reintentar
}
```

### Manejo de Errores Dio

El `ErrorHandler` maneja automáticamente todos los tipos de `DioException`:

- `connectionTimeout` → `TimeoutFailure`
- `sendTimeout` → `TimeoutFailure`
- `receiveTimeout` → `TimeoutFailure`
- `badResponse` → Mapea a failure según código HTTP
- `cancel` → `CancelledFailure`
- `connectionError` → `NetworkFailure`
- `badCertificate` → `ServerFailure`
- `unknown` → `UnknownFailure` o `NetworkFailure`

### Mapeo de Códigos HTTP

```dart
400 → ClientFailure
401 → UnauthorizedFailure / TokenExpiredFailure
403 → ForbiddenFailure
404 → NotFoundFailure
409 → DuplicateEmailFailure (si mensaje contiene "email")
422 → ValidationFailure (con mapa de errores)
429 → ClientFailure (rate limit)
5xx → ServerFailure
```

---

## 📱 Integración con UI

### Snackbars Automáticos

```dart
// En cualquier widget
if (state.failure != null) {
  ErrorHandler.showError(context, state.failure!);
}

// Tipos de snackbar según failure:
// NetworkFailure → AppSnackbar.noConnection()
// UnauthorizedFailure → AppSnackbar.error() (5 segundos)
// ValidationFailure → AppSnackbar.warning() (primer error)
// ServerFailure → AppSnackbar.error() (mensaje genérico)
// Otros → AppSnackbar.error() (mensaje del failure)
```

### Dialogs con Retry

```dart
await ErrorHandler.showErrorDialog(
  context,
  failure,
  onRetry: () {
    // Lógica para reintentar
    provider.retry();
  },
);
```

### Estado de Error en Widgets

```dart
// ErrorView (widget reutilizable de Phase 1.2)
if (state.failure != null) {
  return ErrorView(
    message: ErrorHandler.getUserFriendlyMessage(state.failure!),
    onRetry: state.canRetry ? () => provider.retry() : null,
  );
}
```

---

## 🔍 Helpers Útiles

### Mensaje Amigable

```dart
final userMessage = ErrorHandler.getUserFriendlyMessage(failure);
// NetworkFailure → "No hay conexión a internet"
// TimeoutFailure → "La solicitud tardó demasiado"
// ServerFailure → "Error del servidor"
// etc.
```

### Verificaciones

```dart
// ¿Puede reintentar?
final canRetry = ErrorHandler.isRecoverable(failure);

// ¿Es error de red?
final isNetwork = ErrorHandler.isNetworkError(failure);

// ¿Es error de auth?
final isAuth = ErrorHandler.isAuthError(failure);
```

---

## 🎨 Ejemplos Completos

### Ejemplo 1: Service con Manejo de Errores

```dart
class ProductosService {
  final Dio dio;

  ProductosService(this.dio);

  Future<List<Producto>> getProductos({int page = 1}) async {
    try {
      AppLogger.apiRequest('GET', '/productos', queryParams: {'page': page});
      
      final response = await dio.get(
        '/productos',
        queryParameters: {'page': page, 'limit': 20},
      );

      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        return data.map((json) => Producto.fromJson(json)).toList();
      }

      throw ServerException(message: 'Respuesta inesperada del servidor');
    } on DioException catch (e, stackTrace) {
      // Manejado automáticamente por ErrorHandler
      throw ErrorHandler.handleError(e, stackTrace: stackTrace);
    } catch (e, stackTrace) {
      // Cualquier otro error
      throw ErrorHandler.handleError(e, stackTrace: stackTrace);
    }
  }
}
```

### Ejemplo 2: Provider con Manejo Completo

```dart
class ProductosProvider extends ChangeNotifier {
  final ProductosService _service;
  
  List<Producto> _productos = [];
  Failure? _failure;
  bool _isLoading = false;

  List<Producto> get productos => _productos;
  Failure? get failure => _failure;
  bool get isLoading => _isLoading;
  bool get hasError => _failure != null;
  bool get canRetry => _failure != null && ErrorHandler.isRecoverable(_failure!);

  Future<void> loadProductos() async {
    try {
      _isLoading = true;
      _failure = null;
      notifyListeners();

      _productos = await _service.getProductos();
      
      AppLogger.i('Productos cargados exitosamente: ${_productos.length}');
    } catch (e) {
      _failure = e is Failure ? e : ErrorHandler.handleError(e);
      AppLogger.e('Error cargando productos', error: _failure);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void retry() => loadProductos();
}
```

### Ejemplo 3: Widget con Manejo de Estados

```dart
class ProductosScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<ProductosProvider>(
      builder: (context, provider, child) {
        // Loading
        if (provider.isLoading && provider.productos.isEmpty) {
          return const LoadingIndicator();
        }

        // Error
        if (provider.hasError && provider.productos.isEmpty) {
          return ErrorView(
            message: ErrorHandler.getUserFriendlyMessage(provider.failure!),
            onRetry: provider.canRetry ? provider.retry : null,
          );
        }

        // Empty
        if (provider.productos.isEmpty) {
          return const EmptyState(
            message: 'No hay productos disponibles',
          );
        }

        // Success
        return RefreshIndicator(
          onRefresh: provider.loadProductos,
          child: ListView.builder(
            itemCount: provider.productos.length,
            itemBuilder: (context, index) {
              return ProductCard(producto: provider.productos[index]);
            },
          ),
        );
      },
    );
  }
}
```

---

## ✅ Mejores Prácticas

1. **Siempre capturar errores específicos primero**
   ```dart
   try {
     // código
   } on DioException catch (e) {
     // manejo específico
   } on AppException catch (e) {
     // manejo específico
   } catch (e) {
     // manejo genérico
   }
   ```

2. **Usar ErrorHandler.handleError para conversión**
   ```dart
   catch (e, stackTrace) {
     final failure = ErrorHandler.handleError(e, stackTrace: stackTrace);
   }
   ```

3. **Loggear errores importantes**
   ```dart
   AppLogger.e('Contexto del error', error: failure, stackTrace: stackTrace);
   ```

4. **Mostrar errores al usuario de forma amigable**
   ```dart
   ErrorHandler.showError(context, failure);
   ```

5. **Proporcionar opción de reintentar en errores recuperables**
   ```dart
   if (ErrorHandler.isRecoverable(failure)) {
     // Mostrar botón de reintentar
   }
   ```

6. **No exponer detalles técnicos al usuario**
   ```dart
   // ❌ Malo
   Text(failure.toString());
   
   // ✅ Bueno
   Text(ErrorHandler.getUserFriendlyMessage(failure));
   ```

---

## 🎯 Integración con Backend

El sistema está alineado con el backend de Black Gym:

```javascript
// Respuesta típica del backend
{
  "success": false,
  "error": "PRODUCT_NOT_FOUND",
  "message": "Producto no encontrado"
}
```

El `ErrorHandler` extrae automáticamente:
- `message` → Mostrado al usuario
- `error` → Usado como código de error
- `statusCode` → Mapeado a failure apropiado

---

## 📊 Estado Actual

✅ **Sistema de Excepciones** - 30+ excepciones personalizadas  
✅ **Sistema de Failures** - 30+ failures inmutables  
✅ **ErrorHandler Central** - Conversión automática y utilidades  
✅ **Integración con Dio** - Manejo completo de DioException  
✅ **Helpers de UI** - Snackbars y dialogs automáticos  
✅ **Logging Integrado** - Todos los errores se loggean  

---

## 🚀 Próximos Pasos

1. **Fase 1.5**: Implementar Network Layer con interceptors
2. **Integrar ErrorHandler** en interceptor de Dio
3. **Probar** con endpoints reales del backend
4. **Ajustar mensajes** según feedback de usuarios

---

**Última actualización:** 11 de octubre de 2025  
**Versión:** 1.0  
**Estado:** ✅ Completo
