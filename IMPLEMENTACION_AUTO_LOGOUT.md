# 🔐 IMPLEMENTACIÓN AUTO-LOGOUT - BLACK GYM

## 📋 Resumen

Sistema completo de auto-logout implementado para manejar tokens JWT expirados de forma elegante y user-friendly.

---

## 🎯 Objetivo

Cuando un usuario tiene un token expirado (401 Unauthorized), el sistema debe:

1. ✅ Detectar automáticamente el error 401
2. ✅ Mostrar un diálogo informativo al usuario
3. ✅ Limpiar las credenciales almacenadas
4. ✅ Redirigir automáticamente al login
5. ✅ Limpiar el stack de navegación

---

## 🏗️ Arquitectura Implementada

### 1️⃣ NavigationService (Singleton)

**Archivo:** `lib/core/navigation/navigation_service.dart`

```dart
class NavigationService {
  static final NavigationService instance = NavigationService._();
  
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  
  BuildContext? get context => navigatorKey.currentContext;
  
  void navigateAndRemoveUntil(String route) {
    final ctx = context;
    if (ctx != null) {
      while (ctx.canPop()) {
        ctx.pop();
      }
      ctx.go(route);
    }
  }
}
```

**Características:**
- Singleton pattern para acceso global
- `navigatorKey` conectado a GoRouter
- Métodos de navegación sin necesidad de BuildContext
- Limpia todo el stack antes de navegar

---

### 2️⃣ TokenExpiredDialog

**Archivo:** `lib/shared/widgets/token_expired_dialog.dart`

```dart
class TokenExpiredDialog extends StatelessWidget {
  static void show(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const TokenExpiredDialog(),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.cardBackground,
      icon: Icon(Icons.lock_clock_rounded, color: AppColors.primary),
      title: Text('⏰ Sesión Expirada'),
      content: Column(
        children: [
          Text('Tu sesión ha caducado por seguridad...'),
          LinearProgressIndicator(),
          Text('Redirigiendo al login...'),
        ],
      ),
    );
  }
}
```

**Características:**
- No se puede cerrar (barrierDismissible: false)
- Diseño coherente con AppColors
- Mensaje claro y profesional
- Indicador de progreso visual

---

### 3️⃣ ApiInterceptor (Manejo de 401)

**Archivo:** `lib/core/network/api_interceptor.dart`

```dart
case DioExceptionType.badResponse:
  exception = await _handleBadResponse(err);
  
  if (err.response?.statusCode == 401) {
    AppLogger.w('🔐 Token expirado, limpiando credenciales...');
    
    // 1. Limpiar credenciales
    await _secureStorage.delete(key: 'auth_token');
    await _secureStorage.delete(key: 'user_data');
    
    // 2. Mostrar diálogo
    final context = NavigationService.instance.context;
    if (context != null) {
      TokenExpiredDialog.show(context);
      
      // 3. Redirigir después de 2 segundos
      Future.delayed(const Duration(seconds: 2), () {
        NavigationService.instance.navigateAndRemoveUntil('/login');
      });
    } else {
      // Fallback si no hay context
      Future.delayed(const Duration(milliseconds: 500), () {
        NavigationService.instance.navigateAndRemoveUntil('/login');
      });
    }
  }
  break;
```

**Flujo de Ejecución:**
1. Detecta respuesta 401
2. Escribe log de warning
3. Limpia token y datos de usuario de SecureStorage
4. Muestra diálogo al usuario
5. Espera 2 segundos
6. Redirige a `/login` limpiando el stack

---

### 4️⃣ GoRouter Configuration

**Archivo:** `lib/config/routes.dart`

```dart
final router = GoRouter(
  navigatorKey: NavigationService.instance.navigatorKey, // ✅ Conectado
  initialLocation: '/splash',
  routes: [...],
  redirect: (context, state) {...},
);
```

**Cambios:**
- Agregado `navigatorKey` del NavigationService
- Permite navegación global sin BuildContext

---

## 🔄 Flujo Completo

### Escenario: Usuario con Token Expirado

```
┌─────────────────────────────────────────────────────────┐
│ Usuario intenta actualizar perfil                       │
│ Token JWT expirado (>24h)                              │
└─────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────┐
│ Dio envía request con token expirado                    │
│ POST /api/usuarios/perfil                              │
│ Authorization: Bearer <expired_token>                   │
└─────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────┐
│ Backend responde: 401 Unauthorized                       │
│ { success: false, message: 'TOKEN_EXPIRED' }           │
└─────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────┐
│ ApiInterceptor.onError detecta statusCode == 401        │
│ AppLogger.w('🔐 Token expirado...')                     │
└─────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────┐
│ Limpia credenciales:                                     │
│ - _secureStorage.delete('auth_token')                   │
│ - _secureStorage.delete('user_data')                    │
└─────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────┐
│ Muestra TokenExpiredDialog:                             │
│ ┌───────────────────────────────────────────┐          │
│ │  🔒 ⏰ Sesión Expirada                    │          │
│ │                                            │          │
│ │  Tu sesión ha caducado por seguridad.     │          │
│ │  Inicia sesión nuevamente para continuar. │          │
│ │                                            │          │
│ │  [███████████░░░░░] 50%                   │          │
│ │  Redirigiendo al login...                 │          │
│ └───────────────────────────────────────────┘          │
└─────────────────────────────────────────────────────────┘
                        ↓
                   (2 segundos)
                        ↓
┌─────────────────────────────────────────────────────────┐
│ NavigationService.navigateAndRemoveUntil('/login')      │
│ - Limpia todo el stack de navegación                    │
│ - Redirige a pantalla de login                         │
└─────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────┐
│ Usuario ve LoginScreen                                  │
│ - Estado: deslogueado                                   │
│ - Token: null                                           │
│ - Puede iniciar sesión nuevamente                      │
└─────────────────────────────────────────────────────────┘
```

---

## ✅ Ventajas de la Implementación

### 1. **Experiencia de Usuario Mejorada**
- ✅ Mensaje claro y profesional
- ✅ No interrumpe bruscamente la navegación
- ✅ Indicador visual de progreso
- ✅ Auto-redirect después de leer el mensaje

### 2. **Seguridad**
- ✅ Limpia todas las credenciales almacenadas
- ✅ Previene uso de tokens expirados
- ✅ Fuerza re-autenticación

### 3. **Arquitectura Limpia**
- ✅ Navegación sin BuildContext (NavigationService)
- ✅ Separación de responsabilidades
- ✅ Código reutilizable y testeable
- ✅ Patrón Singleton bien implementado

### 4. **Mantenibilidad**
- ✅ Fácil de modificar el mensaje del diálogo
- ✅ Tiempo de redirección configurable
- ✅ Logging para debugging
- ✅ Fallback si no hay contexto disponible

---

## 🧪 Casos de Prueba

### Test 1: Token Expirado en Actualización de Perfil
```
1. Login con credenciales válidas
2. Esperar >24h (o modificar token manualmente)
3. Ir a Perfil → Editar Perfil
4. Cambiar nombre
5. Click "Guardar Cambios"

ESPERADO:
- ✅ Muestra TokenExpiredDialog
- ✅ Limpia credenciales
- ✅ Redirige a login después de 2s
- ✅ No muestra errores en consola
```

### Test 2: Token Expirado en Cargar Datos
```
1. Login con credenciales válidas
2. Esperar >24h
3. Abrir la app
4. Navegar a cualquier pantalla que cargue datos

ESPERADO:
- ✅ Detecta 401 en primera petición
- ✅ Muestra diálogo
- ✅ Redirige a login
```

### Test 3: Sin Contexto Disponible (Edge Case)
```
1. Token expira
2. NavigationService.context es null
3. Interceptor maneja error 401

ESPERADO:
- ✅ No muestra diálogo
- ✅ Limpia credenciales
- ✅ Redirige directamente con delay de 500ms
- ✅ No crashea la app
```

---

## 🚀 Próximas Mejoras (Opcional)

### 1. Refresh Token
```dart
// TODO: Implementar refresh token automático
// Si el token está por expirar, renovarlo automáticamente
// sin forzar al usuario a re-autenticarse
```

### 2. Contador Visual
```dart
// TODO: Mostrar countdown de 3...2...1 en el diálogo
// Mejorar feedback visual al usuario
```

### 3. Analytics
```dart
// TODO: Trackear cuándo los usuarios son deslogueados
// Ayuda a detectar problemas de expiración frecuente
```

### 4. Preferencias de Usuario
```dart
// TODO: Permitir "Recordar sesión por 7 días"
// Usar refresh tokens de larga duración
```

---

## 📝 Archivos Modificados

### Nuevos Archivos
- ✅ `lib/core/navigation/navigation_service.dart` (44 líneas)
- ✅ `lib/shared/widgets/token_expired_dialog.dart` (65 líneas)

### Archivos Modificados
- ✅ `lib/core/network/api_interceptor.dart` - Manejo de 401
- ✅ `lib/config/routes.dart` - navigatorKey agregado
- ✅ `lib/shared/models/user.dart` - Removido campo fechaUltimaActualizacion
- ✅ `lib/shared/models/user.g.dart` - Regenerado (9 campos)

---

## 🎨 Diseño del Diálogo

### Colores Utilizados (AppColors)
```dart
backgroundColor: AppColors.cardBackground  // #2A2A2A
border: AppColors.primary.withOpacity(0.3) // #27C862 30%
icon: AppColors.primary                    // #27C862
progress: AppColors.primary                // #27C862
progressBg: AppColors.surface              // #1A1A1A
```

### Fuentes
```dart
title: fontSize: 24, fontWeight: bold
content: fontSize: 16, color: white70
redirect: fontSize: 14, color: primary, fontWeight: w500
```

---

## 📊 Estado del Proyecto

### ✅ COMPLETADO
- [x] NavigationService singleton
- [x] TokenExpiredDialog widget
- [x] ApiInterceptor manejo 401
- [x] GoRouter con navigatorKey
- [x] Limpieza de credenciales
- [x] Auto-redirect a login
- [x] Logging de eventos
- [x] Fallback sin contexto

### ⏸️ PENDIENTE DE TESTING
- [ ] Test con token expirado real
- [ ] Test de flujo completo
- [ ] Test de edge cases
- [ ] Validar UX en producción

### 🎯 PRÓXIMOS PASOS
1. Compilar y ejecutar la app
2. Probar el flujo de auto-logout
3. Verificar que el diálogo se muestra correctamente
4. Validar que la redirección funciona
5. (Opcional) Implementar refresh token

---

## 💡 Conclusión

El sistema de auto-logout está completamente implementado y listo para usar. 

**Beneficios principales:**
- ✅ Experiencia de usuario profesional
- ✅ Seguridad mejorada
- ✅ Código limpio y mantenible
- ✅ Fácil de extender (refresh token)

**Impacto en la app:**
- ✅ No más errores 401 sin manejar
- ✅ No más pantallas bloqueadas
- ✅ Usuario siempre sabe qué está pasando
- ✅ Mantiene "estabilidad emocional y mental" del usuario 😌

---

**Fecha:** 2024
**Versión:** 1.0
**Estado:** ✅ IMPLEMENTADO - Pendiente de testing
