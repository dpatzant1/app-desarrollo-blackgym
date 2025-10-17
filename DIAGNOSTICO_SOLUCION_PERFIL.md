# 🔍 DIAGNÓSTICO Y SOLUCIÓN - Actualización de Perfil

## 📋 Problema Reportado

1. **Login funciona correctamente** - Backend devuelve "Login exitoso"
2. **Al intentar actualizar perfil** - Error 401 "Token de autenticación requerido"
3. **Timeout en la petición** - La solicitud tarda demasiado

## 🔍 Análisis de Logs

### Logs de Flutter (Error 401)
```
⚠️ Error 401 pero NO es token expirado: Token de autenticación requerido
❌ API ERROR: PUT /usuarios/perfil
TimeoutFailure: La solicitud tardó demasiado tiempo
```

### Logs del Backend
```
✅ Servidor corriendo en: http://localhost:3000
✅ CORS configurado correctamente
✅ Endpoint disponible: PUT /api/usuarios/perfil
```

## 🐛 Causa Raíz Identificada

El problema tiene **TRES capas**:

### 1. Token NO se envía en las peticiones ❌

**Evidencia:**
- Backend responde: "Token de autenticación requerido"
- Interceptor dice: "Token JWT agregado al request"
- **Contradicción**: El backend NO lo está recibiendo

**Causa:** 
El `ApiInterceptor.onRequest` es **async** pero no está usando `await` correctamente con `FlutterSecureStorage`.

**Código Actual (MAL):**
```dart
@override
void onRequest(
  RequestOptions options,
  RequestInterceptorHandler handler,
) async {  // ❌ async sin await
  final token = await _secureStorage.read(key: 'auth_token');
  if (token != null) {
    options.headers['Authorization'] = 'Bearer $token';
  }
  handler.next(options); // ❌ Se ejecuta ANTES de que termine await
}
```

**Problema:**
- El método `onRequest` retorna `void` (no `Future<void>`)
- Cuando llamas `handler.next()`, la petición se envía INMEDIATAMENTE
- El `await _secureStorage.read()` podría no haber terminado aún
- Resultado: petición sin token

### 2. SecureStorage es lento en primera lectura ⏱️

`FlutterSecureStorage` puede tardar 50-200ms en la primera lectura después de iniciar la app. Si la petición se envía antes, el token no estará presente.

### 3. Timeout muy corto para operaciones con SecureStorage ⏳

El timeout configurado puede ser insuficiente cuando se combinan:
- Lectura de SecureStorage (50-200ms)
- Request HTTP (50-500ms)
- Procesamiento backend (50-200ms)

## ✅ Solución Definitiva

### Paso 1: Corregir `ApiInterceptor.onRequest`

El método debe esperar REALMENTE a que el token se lea antes de enviar la petición.

**Archivo:** `lib/core/network/api_interceptor.dart`

```dart
@override
void onRequest(
  RequestOptions options,
  RequestInterceptorHandler handler,
) async {
  // Log del request
  AppLogger.apiRequest(options.method, options.path);

  try {
    // ✅ ESPERAR a que se lea el token ANTES de continuar
    final token = await _secureStorage.read(key: 'auth_token');
    
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      AppLogger.d('🔑 Token agregado: ${token.substring(0, 20)}...');
    } else {
      AppLogger.w('⚠️ No se encontró token en SecureStorage');
      AppLogger.w('⚠️ Request sin autenticación: ${options.method} ${options.path}');
    }

    // Agregar headers adicionales
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';

    // ✅ Continuar solo DESPUÉS de agregar el token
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
```

**Cambios clave:**
1. ✅ Mantenemos `async` en la firma
2. ✅ Usamos `try-catch` para manejar errores
3. ✅ Llamamos `handler.next()` SOLO después del await
4. ✅ Agregamos log con primeros 20 caracteres del token (debugging)
5. ✅ Usamos `handler.reject()` si hay error

### Paso 2: Aumentar timeout para operaciones de perfil

**Archivo:** `lib/core/network/api_client.dart`

```dart
// Timeout específico para operaciones de perfil
static const Duration _profileTimeout = Duration(seconds: 15);

Future<Response> put(
  String path, {
  Map<String, dynamic>? data,
  Map<String, dynamic>? queryParameters,
  Options? options,
}) async {
  try {
    AppLogger.d('🔄 PUT $path');
    
    // ✅ Timeout más largo para operaciones de perfil
    final timeout = path.contains('/perfil') || path.contains('/usuarios')
        ? _profileTimeout
        : _defaultTimeout;
    
    final response = await _dio.put(
      path,
      data: data,
      queryParameters: queryParameters,
      options: (options ?? Options()).copyWith(
        receiveTimeout: timeout,
        sendTimeout: timeout,
      ),
    );
    
    return response;
  } catch (e) {
    // ... manejo de errores
  }
}
```

### Paso 3: Verificar que el token se guarda correctamente después del login

**Archivo:** `lib/shared/services/auth_service.dart`

Agregar logging después de guardar el token:

```dart
static Future<User> login(String email, String password) async {
  try {
    // ... código existente de login ...
    
    // Guardar token
    await _secureStorage.write(key: 'auth_token', value: token);
    await _secureStorage.write(key: 'user_data', value: jsonEncode(user.toJson()));
    
    // ✅ VERIFICAR que se guardó correctamente
    final tokenGuardado = await _secureStorage.read(key: 'auth_token');
    if (tokenGuardado == null) {
      AppLogger.e('❌ ERROR: Token NO se guardó en SecureStorage');
      throw const ServerException(message: 'Error al guardar credenciales');
    } else {
      AppLogger.i('✅ Token guardado correctamente: ${tokenGuardado.substring(0, 20)}...');
    }
    
    return user;
  } catch (e) {
    // ... manejo de errores
  }
}
```

### Paso 4: Limpiar archivos innecesarios

Los siguientes archivos se crearon para auto-logout pero NO son necesarios ahora:

```bash
# Eliminar estos archivos:
lib/shared/widgets/token_expired_dialog.dart
lib/core/navigation/navigation_service.dart
IMPLEMENTACION_AUTO_LOGOUT.md
```

**Razón:** El auto-logout solo debe activarse cuando el backend responda "TOKEN_EXPIRED", cosa que solo pasa después de 30 días. No necesitamos diálogo ni navegación especial por ahora.

### Paso 5: Simplificar el manejo de 401 en ApiInterceptor

**Archivo:** `lib/core/network/api_interceptor.dart`

```dart
case DioExceptionType.badResponse:
  exception = await _handleBadResponse(err);
  
  // ✅ Solo loguear 401, no hacer auto-logout aún
  if (err.response?.statusCode == 401) {
    final data = err.response?.data;
    String? message;
    
    if (data is Map<String, dynamic>) {
      message = data['message'] as String? ?? 
                data['error'] as String? ?? 
                data['msg'] as String?;
    }
    
    AppLogger.w('⚠️ Error 401 - No autorizado');
    AppLogger.w('⚠️ Mensaje del backend: $message');
    AppLogger.w('⚠️ Esto sugiere que el token no se envió o es inválido');
  }
  break;
```

## 🧪 Pruebas a Realizar

### Test 1: Verificar que el token se guarda
1. Abrir app
2. Login con `prueba@gmail.com`
3. Buscar en logs:
   ```
   ✅ Token guardado correctamente: eyJhbGciOiJIUzI1NiIs...
   ```

### Test 2: Verificar que el token se lee
1. Después del login
2. Ir a Perfil → Editar
3. Buscar en logs ANTES de guardar:
   ```
   🔑 Token agregado: eyJhbGciOiJIUzI1NiIs...
   ```

### Test 3: Verificar que el backend recibe el token
1. En los logs del backend, deberías ver:
   ```
   [Usuarios] Perfil actualizado: Usuario ID 1
   ```

### Test 4: Actualización exitosa
1. Cambiar nombre en Editar Perfil
2. Click "Guardar"
3. Debe mostrar:
   ```
   ✅ Perfil actualizado correctamente
   ```

## 🎯 Resultado Esperado

Después de aplicar estos cambios:

```
Usuario → Login
  ↓
✅ Token se guarda en SecureStorage
  ↓
Usuario → Perfil → Editar
  ↓
🔄 PUT /usuarios/perfil
  ↓
🔑 Interceptor lee token (await completa)
  ↓
📤 Request con Authorization: Bearer <token>
  ↓
Backend valida token ✅
  ↓
Backend actualiza perfil ✅
  ↓
✅ "Perfil actualizado correctamente"
```

## 📝 Resumen de Cambios

| Archivo | Cambio | Razón |
|---------|--------|-------|
| `api_interceptor.dart` | Mejorar `onRequest` con try-catch | Asegurar que token se agrega ANTES de enviar |
| `api_interceptor.dart` | Simplificar manejo 401 | Solo loguear, no hacer auto-logout todavía |
| `api_client.dart` | Aumentar timeout para `/perfil` | Dar tiempo suficiente a SecureStorage |
| `auth_service.dart` | Agregar logging después de guardar token | Verificar que token se guardó |
| **ELIMINAR** archivos auto-logout | No necesarios aún | Solo crear cuando sea necesario |

## ⚠️ Notas Importantes

1. **NO** crear archivos nuevos innecesarios
2. **SÍ** agregar logging para debugging
3. **SÍ** usar try-catch en operaciones async
4. **NO** asumir que await termina si no esperamos el resultado
5. **SÍ** verificar cada paso con logs

## 🚀 Implementación

Aplicar cambios en este orden:
1. ✅ Corregir `api_interceptor.dart` (onRequest)
2. ✅ Agregar logging en `auth_service.dart`
3. ✅ Aumentar timeout en `api_client.dart`
4. ✅ Simplificar manejo 401
5. ✅ Compilar y probar
6. ✅ Verificar logs
7. ✅ Eliminar archivos innecesarios (opcional)

---

**Fecha:** 2024-10-16
**Estado:** 🔧 SOLUCIÓN LISTA PARA IMPLEMENTAR
**Prioridad:** 🔴 ALTA - Funcionalidad crítica bloqueada
