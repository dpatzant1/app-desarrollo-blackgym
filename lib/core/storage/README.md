# 💾 Storage Layer - Black Gym App

Sistema completo de almacenamiento de datos para la aplicación móvil Black Gym.

---

## 📁 Estructura

```
lib/core/storage/
├── secure_storage.dart      # Almacenamiento seguro (JWT, tokens)
├── local_storage.dart       # Preferencias y configuraciones
├── cache_manager.dart       # Cache inteligente con TTL
├── FASE_1.6_COMPLETADA.md  # Documentación de completación
└── README.md               # Este archivo
```

---

## 🎯 Propósito

El Storage Layer gestiona tres tipos de almacenamiento:

1. **Seguro** (SecureStorage): Datos sensibles encriptados
2. **Local** (LocalStorage): Preferencias y configuraciones
3. **Cache** (CacheManager): Datos temporales de la API

---

## 🔐 SecureStorage

### Uso básico

```dart
final secureStorage = SecureStorage();
await secureStorage.init();

// Guardar token JWT
await secureStorage.saveToken('eyJhbGc...');

// Leer token
final token = await secureStorage.getToken();

// Verificar si hay token
if (await secureStorage.hasToken()) {
  // Usuario autenticado
}

// Logout (limpiar sesión)
await secureStorage.clearSession();
```

### Métodos disponibles

#### Tokens
- `saveToken(String token)` - Guardar JWT
- `getToken()` - Obtener JWT
- `hasToken()` - Verificar si existe
- `deleteToken()` - Eliminar JWT
- `saveRefreshToken(String token)` - Guardar refresh token
- `getRefreshToken()` - Obtener refresh token
- `deleteRefreshToken()` - Eliminar refresh token

#### Datos de usuario
- `saveUserId(int id)` - Guardar ID
- `getUserId()` - Obtener ID
- `saveUserEmail(String email)` - Guardar email
- `getUserEmail()` - Obtener email
- `saveUserName(String name)` - Guardar nombre
- `getUserName()` - Obtener nombre

#### Métodos generales
- `write(String key, String value)` - Guardar cualquier dato
- `read(String key)` - Leer cualquier dato
- `delete(String key)` - Eliminar dato
- `containsKey(String key)` - Verificar existencia
- `getAllKeys()` - Obtener todas las keys
- `clearSession()` - Limpiar sesión completa
- `clearAll()` - Eliminar TODO (⚠️ usar con cuidado)

---

## 📝 LocalStorage

### Uso básico

```dart
final localStorage = LocalStorage();
await localStorage.init();

// Guardar preferencias
await localStorage.saveThemeMode('dark');
await localStorage.saveNotificationsEnabled(true);
await localStorage.saveLanguage('es');

// Leer preferencias
final theme = localStorage.getThemeMode();
final notificationsEnabled = localStorage.getNotificationsEnabled();
final language = localStorage.getLanguage();

// Historial de búsqueda
await localStorage.addSearchTerm('proteína');
final history = localStorage.getSearchHistory(); // ['proteína', ...]

// Favoritos
await localStorage.addFavoriteProduct(123);
final isFavorite = localStorage.isFavoriteProduct(123); // true
```

### Métodos disponibles

#### Tipos básicos
- `saveString(String key, String value)` - Guardar String
- `getString(String key, {String? defaultValue})` - Obtener String
- `saveInt(String key, int value)` - Guardar Int
- `getInt(String key, {int? defaultValue})` - Obtener Int
- `saveBool(String key, bool value)` - Guardar Bool
- `getBool(String key, {bool? defaultValue})` - Obtener Bool
- `saveDouble(String key, double value)` - Guardar Double
- `getDouble(String key, {double? defaultValue})` - Obtener Double
- `saveStringList(String key, List<String> value)` - Guardar lista
- `getStringList(String key, {List<String>? defaultValue})` - Obtener lista

#### Configuraciones
- `saveThemeMode(String mode)` / `getThemeMode()`
- `saveNotificationsEnabled(bool)` / `getNotificationsEnabled()`
- `saveLanguage(String)` / `getLanguage()`
- `setOnboardingCompleted(bool)` / `isOnboardingCompleted()`
- `saveLastSyncTimestamp(int)` / `getLastSyncTimestamp()`
- `saveActiveRoutineId(int)` / `getActiveRoutineId()`
- `saveAppVersion(String)` / `getAppVersion()`

#### Historial de búsqueda
- `addSearchTerm(String term)` - Agregar término (máx 20)
- `getSearchHistory()` - Obtener historial
- `clearSearchHistory()` - Limpiar historial

#### Favoritos
- `addFavoriteProduct(int id)` - Agregar a favoritos
- `removeFavoriteProduct(int id)` - Quitar de favoritos
- `getFavoriteProducts()` - Obtener lista de IDs
- `isFavoriteProduct(int id)` - Verificar si es favorito

#### Métodos generales
- `containsKey(String key)` - Verificar si existe
- `getKeys()` - Obtener todas las keys
- `remove(String key)` - Eliminar key
- `clear()` - Eliminar TODO (⚠️ usar con cuidado)
- `reload()` - Recargar valores
- `exportAllData()` - Exportar datos para backup

---

## 📦 CacheManager

### Uso básico

```dart
final cacheManager = CacheManager();
await cacheManager.init();

// Guardar en cache
await cacheManager.saveProducts(productos);

// Leer de cache
final productos = await cacheManager.getProducts();

if (productos != null) {
  // Usar datos del cache
  return productos;
} else {
  // Hacer petición al backend
  final data = await api.getProductos();
  await cacheManager.saveProducts(data);
  return data;
}

// Invalidar cache cuando sea necesario
await cacheManager.invalidate('products');
```

### Métodos disponibles

#### Métodos genéricos
- `save(String key, dynamic data, {Duration? duration})` - Guardar en cache
- `get(String key)` - Obtener del cache
- `isValid(String key)` - Verificar si está vigente
- `invalidate(String key)` - Invalidar cache
- `invalidateMultiple(List<String> keys)` - Invalidar múltiples
- `clearAll()` - Limpiar TODO el cache

#### Métodos específicos por tipo
- `saveProducts(List)` / `getProducts()`
- `saveCategorias(List)` / `getCategorias()`
- `saveRutinas(List)` / `getRutinas()`
- `saveRecomendaciones(List)` / `getRecomendaciones()`
- `saveProgreso(List)` / `getProgreso()`
- `saveEntrenamientos(List)` / `getEntrenamientos()`
- `saveOrdenes(List)` / `getOrdenes()`
- `saveUserProfile(Map)` / `getUserProfile()`

#### Limpieza y diagnóstico
- `cleanExpiredCache()` - Limpiar cache expirado
- `getCacheInfo()` - Información del cache
- `getCacheSize()` - Tamaño en bytes
- `getCacheSizeFormatted()` - Tamaño legible (KB/MB)
- `printCacheInfo()` - Imprimir info en consola

### Duraciones de cache

| Tipo | Duración | Razón |
|------|----------|-------|
| Productos | 2 horas | Cambian poco |
| Categorías | 24 horas | Casi nunca cambian |
| Rutinas | 30 minutos | Pueden cambiar |
| Recomendaciones | 15 minutos | Frecuentes |
| Progreso | 10 minutos | Debe estar actualizado |
| Entrenamientos | 10 minutos | Recientes |
| Órdenes | 30 minutos | Cambian ocasionalmente |
| User Profile | 1 hora | Cambia poco |

---

## 🚀 Inicialización

En `main.dart`:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar storage
  await SecureStorage().init();
  await LocalStorage().init();
  await CacheManager().init();
  
  runApp(MyApp());
}
```

---

## 💡 Patrones de uso

### Patrón 1: Cache-First

```dart
Future<List<Product>> getProducts() async {
  // 1. Intentar cargar del cache
  final cached = await cacheManager.getProducts();
  if (cached != null) {
    return cached;
  }
  
  // 2. Si no hay cache, hacer petición
  final products = await api.getProducts();
  
  // 3. Guardar en cache
  await cacheManager.saveProducts(products);
  
  return products;
}
```

### Patrón 2: Network-First con fallback

```dart
Future<List<Product>> getProducts() async {
  try {
    // 1. Intentar petición al backend
    final products = await api.getProducts();
    
    // 2. Guardar en cache
    await cacheManager.saveProducts(products);
    
    return products;
  } catch (e) {
    // 3. Si falla, usar cache
    final cached = await cacheManager.getProducts();
    if (cached != null) {
      return cached;
    }
    
    rethrow;
  }
}
```

### Patrón 3: Stale-While-Revalidate

```dart
Future<List<Product>> getProducts() async {
  // 1. Retornar cache inmediatamente (puede estar desactualizado)
  final cached = await cacheManager.getProducts();
  
  // 2. Actualizar en background
  api.getProducts().then((products) {
    cacheManager.saveProducts(products);
    // Notificar UI para actualizar
    notifyListeners();
  });
  
  // 3. Retornar cache (o null si no existe)
  return cached ?? [];
}
```

---

## 🔒 Seguridad

### ✅ Hacer

- Usar `SecureStorage` para tokens JWT
- Usar `SecureStorage` para refresh tokens
- Limpiar sesión completa en logout
- Validar datos antes de guardar
- Manejar errores apropiadamente

### ❌ No hacer

- **NUNCA** guardar contraseñas (ni siquiera en SecureStorage)
- **NUNCA** guardar datos sensibles en LocalStorage
- **NUNCA** guardar tokens en CacheManager
- **NUNCA** compartir datos entre usuarios
- **NUNCA** guardar datos de pago

---

## 📈 Performance

### Tips de optimización

1. **Cache agresivo para datos estáticos:**
   ```dart
   // Categorías cambian raramente
   await cacheManager.saveCategorias(categorias);
   ```

2. **Invalidar cache cuando sea necesario:**
   ```dart
   // Después de crear/editar/eliminar
   await cacheManager.invalidate('products');
   ```

3. **Usar métodos específicos:**
   ```dart
   // Mejor
   await cacheManager.saveProducts(products);
   
   // Menos eficiente
   await cacheManager.save('products', products);
   ```

4. **Limpiar cache expirado periódicamente:**
   ```dart
   // Al iniciar la app o en background
   await cacheManager.cleanExpiredCache();
   ```

---

## 🐛 Debugging

### Información de SecureStorage

```dart
final info = await secureStorage.getDebugInfo();
print(info);
// {
//   'hasToken': true,
//   'userId': 123,
//   'email': 'user@example.com',
//   'name': 'John Doe',
//   'totalKeys': 5,
//   'keys': ['jwt_token', 'user_id', ...]
// }
```

### Información de LocalStorage

```dart
final info = localStorage.getDebugInfo();
print(info);
// {
//   'totalKeys': 10,
//   'keys': ['theme_mode', 'notifications_enabled', ...],
//   'themeMode': 'dark',
//   'notificationsEnabled': true,
//   ...
// }
```

### Información de CacheManager

```dart
await cacheManager.printCacheInfo();
// 📊 ===== CACHE INFO =====
// 📦 Total keys: 5
// 💾 Tamaño: 245.67 KB
//   ✅ products (expira en 87m)
//   ✅ categorias (expira en 1425m)
//   ❌ rutinas (expirado)
// ========================
```

---

## 📚 Referencias

- [flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage)
- [shared_preferences](https://pub.dev/packages/shared_preferences)
- [AppLogger (Phase 1.3)](../utils/logger.dart)

---

**Última actualización:** 11 de octubre de 2025  
**Versión:** 1.0  
**Estado:** ✅ Implementado y funcional
