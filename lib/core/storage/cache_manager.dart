/// Sistema de cache inteligente para la app.
/// 
/// Este servicio gestiona el cacheado de datos de la API para:
/// - Mejorar performance reduciendo llamadas al backend
/// - Permitir funcionamiento offline (modo avión)
/// - Reducir consumo de datos móviles
/// - Mejorar experiencia de usuario con carga instantánea
/// 
/// **Características:**
/// - Cache con expiración automática (TTL)
/// - Invalidación manual de cache
/// - Gestión de memoria con límites de tamaño
/// - Persistencia en SharedPreferences
/// - Cache diferenciado por tipo de dato
/// 
/// **Uso:**
/// ```dart
/// final cacheManager = CacheManager();
/// await cacheManager.init();
/// 
/// // Guardar en cache
/// await cacheManager.saveProducts(productos);
/// 
/// // Leer de cache
/// final productos = await cacheManager.getProducts();
/// 
/// // Verificar si está vigente
/// final isValid = cacheManager.isValid('products');
/// 
/// // Invalidar cache
/// await cacheManager.invalidate('products');
/// ```
library;

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/logger.dart';

/// Manager de cache para datos de la API.
/// 
/// Utiliza SharedPreferences para persistir cache entre sesiones.
class CacheManager {
  // Singleton pattern
  static final CacheManager _instance = CacheManager._internal();
  factory CacheManager() => _instance;
  CacheManager._internal();

  /// Instancia de SharedPreferences
  SharedPreferences? _prefs;

  /// Duración del cache por defecto (30 minutos)
  static const Duration defaultCacheDuration = Duration(minutes: 30);

  /// Keys de cache predefinidas
  static const String _prefixCache = 'cache_';
  static const String _prefixTimestamp = 'cache_timestamp_';

  // Keys específicas por tipo de dato
  static const String keyProducts = 'products';
  static const String keyCategorias = 'categorias';
  static const String keyRutinas = 'rutinas';
  static const String keyRecomendaciones = 'recomendaciones';
  static const String keyProgreso = 'progreso';
  static const String keyEntrenamientos = 'entrenamientos';
  static const String keyOrdenes = 'ordenes';
  static const String keyUserProfile = 'user_profile';

  /// Duración del cache por tipo de dato
  static const Map<String, Duration> cacheDurations = {
    keyProducts: Duration(hours: 2), // Productos cambian poco
    keyCategorias: Duration(hours: 24), // Categorías casi nunca cambian
    keyRutinas: Duration(minutes: 30), // Rutinas pueden cambiar
    keyRecomendaciones: Duration(minutes: 15), // Recomendaciones frecuentes
    keyProgreso: Duration(minutes: 10), // Progreso debe estar actualizado
    keyEntrenamientos: Duration(minutes: 10), // Entrenamientos recientes
    keyOrdenes: Duration(minutes: 30), // Órdenes cambian ocasionalmente
    keyUserProfile: Duration(hours: 1), // Perfil cambia poco
  };

  /// Inicializar CacheManager
  /// 
  /// Debe llamarse al inicio de la app.
  Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      AppLogger.i('✅ CacheManager inicializado correctamente');
      
      // Limpiar cache expirado al iniciar
      await _cleanExpiredCache();
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error inicializando CacheManager', e, stackTrace);
      rethrow;
    }
  }

  /// Verificar si está inicializado
  bool get isInitialized => _prefs != null;

  // ==================== MÉTODOS PRINCIPALES ====================

  /// Guardar datos en cache
  /// 
  /// **Parámetros:**
  /// - `key`: Identificador del cache
  /// - `data`: Datos a cachear (deben ser serializables a JSON)
  /// - `duration`: Duración del cache (opcional, usa default si no se especifica)
  Future<bool> save(
    String key,
    dynamic data, {
    Duration? duration,
  }) async {
    try {
      // Serializar datos a JSON
      final jsonString = jsonEncode(data);
      
      // Guardar datos
      final cacheKey = _prefixCache + key;
      await _prefs!.setString(cacheKey, jsonString);
      
      // Guardar timestamp
      final timestampKey = _prefixTimestamp + key;
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      await _prefs!.setInt(timestampKey, timestamp);
      
      final cacheDuration = duration ?? 
          cacheDurations[key] ?? 
          defaultCacheDuration;
      
      AppLogger.d(
        '💾 Cache guardado: $key (válido por ${cacheDuration.inMinutes}m)',
      );
      
      return true;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando cache: $key', e, stackTrace);
      return false;
    }
  }

  /// Obtener datos del cache
  /// 
  /// Retorna `null` si:
  /// - No existe cache para la key
  /// - El cache ha expirado
  /// - Hay error al deserializar
  Future<dynamic> get(String key) async {
    try {
      // Verificar si el cache es válido
      if (!isValid(key)) {
        AppLogger.d('⏰ Cache expirado o no existe: $key');
        return null;
      }
      
      // Leer datos
      final cacheKey = _prefixCache + key;
      final jsonString = _prefs!.getString(cacheKey);
      
      if (jsonString == null) {
        return null;
      }
      
      // Deserializar
      final data = jsonDecode(jsonString);
      AppLogger.d('📖 Cache leído: $key');
      
      return data;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo cache: $key', e, stackTrace);
      return null;
    }
  }

  /// Verificar si el cache es válido (no ha expirado)
  bool isValid(String key) {
    try {
      final timestampKey = _prefixTimestamp + key;
      final timestamp = _prefs!.getInt(timestampKey);
      
      if (timestamp == null) {
        return false;
      }
      
      final cacheDate = DateTime.fromMillisecondsSinceEpoch(timestamp);
      final now = DateTime.now();
      
      // Obtener duración del cache para esta key
      final duration = cacheDurations[key] ?? defaultCacheDuration;
      
      final expirationDate = cacheDate.add(duration);
      final isValid = now.isBefore(expirationDate);
      
      if (!isValid) {
        AppLogger.d('⏰ Cache expirado: $key');
      }
      
      return isValid;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error verificando validez de cache: $key', e, stackTrace);
      return false;
    }
  }

  /// Invalidar cache (eliminarlo)
  Future<bool> invalidate(String key) async {
    try {
      final cacheKey = _prefixCache + key;
      final timestampKey = _prefixTimestamp + key;
      
      await _prefs!.remove(cacheKey);
      await _prefs!.remove(timestampKey);
      
      AppLogger.d('🗑️ Cache invalidado: $key');
      return true;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error invalidando cache: $key', e, stackTrace);
      return false;
    }
  }

  /// Invalidar múltiples caches
  Future<void> invalidateMultiple(List<String> keys) async {
    for (final key in keys) {
      await invalidate(key);
    }
  }

  /// Limpiar TODO el cache
  Future<bool> clearAll() async {
    try {
      final allKeys = _prefs!.getKeys();
      
      for (final key in allKeys) {
        if (key.startsWith(_prefixCache) || key.startsWith(_prefixTimestamp)) {
          await _prefs!.remove(key);
        }
      }
      
      AppLogger.w('⚠️ Todo el cache fue eliminado');
      return true;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error limpiando cache', e, stackTrace);
      return false;
    }
  }

  // ==================== MÉTODOS ESPECÍFICOS POR TIPO ====================

  /// Guardar productos en cache
  Future<bool> saveProducts(List<dynamic> products) async {
    return await save(keyProducts, products);
  }

  /// Obtener productos del cache
  Future<List<dynamic>?> getProducts() async {
    final data = await get(keyProducts);
    if (data != null && data is List) {
      return data;
    }
    return null;
  }

  /// Guardar categorías en cache
  Future<bool> saveCategorias(List<dynamic> categorias) async {
    return await save(keyCategorias, categorias);
  }

  /// Obtener categorías del cache
  Future<List<dynamic>?> getCategorias() async {
    final data = await get(keyCategorias);
    if (data != null && data is List) {
      return data;
    }
    return null;
  }

  /// Guardar rutinas en cache
  Future<bool> saveRutinas(List<dynamic> rutinas) async {
    return await save(keyRutinas, rutinas);
  }

  /// Obtener rutinas del cache
  Future<List<dynamic>?> getRutinas() async {
    final data = await get(keyRutinas);
    if (data != null && data is List) {
      return data;
    }
    return null;
  }

  /// Guardar recomendaciones en cache
  Future<bool> saveRecomendaciones(List<dynamic> recomendaciones) async {
    return await save(keyRecomendaciones, recomendaciones);
  }

  /// Obtener recomendaciones del cache
  Future<List<dynamic>?> getRecomendaciones() async {
    final data = await get(keyRecomendaciones);
    if (data != null && data is List) {
      return data;
    }
    return null;
  }

  /// Guardar progreso en cache
  Future<bool> saveProgreso(List<dynamic> progreso) async {
    return await save(keyProgreso, progreso);
  }

  /// Obtener progreso del cache
  Future<List<dynamic>?> getProgreso() async {
    final data = await get(keyProgreso);
    if (data != null && data is List) {
      return data;
    }
    return null;
  }

  /// Guardar entrenamientos en cache
  Future<bool> saveEntrenamientos(List<dynamic> entrenamientos) async {
    return await save(keyEntrenamientos, entrenamientos);
  }

  /// Obtener entrenamientos del cache
  Future<List<dynamic>?> getEntrenamientos() async {
    final data = await get(keyEntrenamientos);
    if (data != null && data is List) {
      return data;
    }
    return null;
  }

  /// Guardar órdenes en cache
  Future<bool> saveOrdenes(List<dynamic> ordenes) async {
    return await save(keyOrdenes, ordenes);
  }

  /// Obtener órdenes del cache
  Future<List<dynamic>?> getOrdenes() async {
    final data = await get(keyOrdenes);
    if (data != null && data is List) {
      return data;
    }
    return null;
  }

  /// Guardar perfil de usuario en cache
  Future<bool> saveUserProfile(Map<String, dynamic> profile) async {
    return await save(keyUserProfile, profile);
  }

  /// Obtener perfil de usuario del cache
  Future<Map<String, dynamic>?> getUserProfile() async {
    final data = await get(keyUserProfile);
    if (data != null && data is Map<String, dynamic>) {
      return data;
    }
    return null;
  }

  // ==================== MÉTODOS DE LIMPIEZA ====================

  /// Limpiar cache expirado automáticamente
  Future<void> _cleanExpiredCache() async {
    try {
      final allKeys = _prefs!.getKeys();
      int cleanedCount = 0;
      
      for (final key in allKeys) {
        if (key.startsWith(_prefixTimestamp)) {
          final cacheKey = key.replaceFirst(_prefixTimestamp, '');
          
          if (!isValid(cacheKey)) {
            await invalidate(cacheKey);
            cleanedCount++;
          }
        }
      }
      
      if (cleanedCount > 0) {
        AppLogger.i('🧹 Cache expirado limpiado: $cleanedCount items');
      }
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error limpiando cache expirado', e, stackTrace);
    }
  }

  /// Limpiar cache manualmente (llamar cuando sea necesario)
  Future<void> cleanExpiredCache() async {
    await _cleanExpiredCache();
  }

  // ==================== DIAGNÓSTICO ====================

  /// Obtener información del cache
  Map<String, dynamic> getCacheInfo() {
    try {
      final allKeys = _prefs!.getKeys();
      final cacheKeys = allKeys
          .where((key) => key.startsWith(_prefixCache))
          .map((key) => key.replaceFirst(_prefixCache, ''))
          .toList();
      
      final info = <String, dynamic>{
        'totalCacheKeys': cacheKeys.length,
        'cacheKeys': cacheKeys,
      };
      
      // Información por cada key
      for (final key in cacheKeys) {
        final timestampKey = _prefixTimestamp + key;
        final timestamp = _prefs!.getInt(timestampKey);
        
        if (timestamp != null) {
          final cacheDate = DateTime.fromMillisecondsSinceEpoch(timestamp);
          final duration = cacheDurations[key] ?? defaultCacheDuration;
          final expirationDate = cacheDate.add(duration);
          final isValid = DateTime.now().isBefore(expirationDate);
          final minutesRemaining = isValid 
              ? expirationDate.difference(DateTime.now()).inMinutes 
              : 0;
          
          info[key] = {
            'valid': isValid,
            'cachedAt': cacheDate.toIso8601String(),
            'expiresAt': expirationDate.toIso8601String(),
            'minutesRemaining': minutesRemaining,
          };
        }
      }
      
      return info;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error obteniendo info de cache', e, stackTrace);
      return {'error': e.toString()};
    }
  }

  /// Obtener tamaño aproximado del cache
  Future<int> getCacheSize() async {
    try {
      int totalSize = 0;
      final allKeys = _prefs!.getKeys();
      
      for (final key in allKeys) {
        if (key.startsWith(_prefixCache)) {
          final value = _prefs!.getString(key);
          if (value != null) {
            totalSize += value.length;
          }
        }
      }
      
      return totalSize;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error calculando tamaño de cache', e, stackTrace);
      return 0;
    }
  }

  /// Obtener tamaño del cache en formato legible
  Future<String> getCacheSizeFormatted() async {
    final size = await getCacheSize();
    
    if (size < 1024) {
      return '$size B';
    } else if (size < 1024 * 1024) {
      return '${(size / 1024).toStringAsFixed(2)} KB';
    } else {
      return '${(size / (1024 * 1024)).toStringAsFixed(2)} MB';
    }
  }

  /// Imprimir información detallada del cache (debug)
  Future<void> printCacheInfo() async {
    final info = getCacheInfo();
    final size = await getCacheSizeFormatted();
    
    AppLogger.d('📊 ===== CACHE INFO =====');
    AppLogger.d('📦 Total keys: ${info['totalCacheKeys']}');
    AppLogger.d('💾 Tamaño: $size');
    
    for (final key in info['cacheKeys'] as List) {
      final keyInfo = info[key];
      if (keyInfo != null && keyInfo is Map) {
        final valid = keyInfo['valid'] ? '✅' : '❌';
        final minutes = keyInfo['minutesRemaining'];
        AppLogger.d('  $valid $key (expira en ${minutes}m)');
      }
    }
    
    AppLogger.d('========================');
  }
}
