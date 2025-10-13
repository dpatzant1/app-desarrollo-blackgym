/// Wrapper para shared_preferences que maneja el almacenamiento local no sensible.
/// 
/// Este servicio encapsula shared_preferences para:
/// - Almacenar preferencias del usuario
/// - Guardar configuraciones de la app
/// - Cachear datos no sensibles
/// - Gestionar flags y estados
/// 
/// **Uso:**
/// ```dart
/// final localStorage = LocalStorage();
/// 
/// // Guardar datos
/// await localStorage.saveString('theme', 'dark');
/// await localStorage.saveBool('notifications_enabled', true);
/// await localStorage.saveInt('last_sync', timestamp);
/// 
/// // Leer datos
/// final theme = localStorage.getString('theme');
/// final notificationsEnabled = localStorage.getBool('notifications_enabled');
/// 
/// // Limpiar datos
/// await localStorage.remove('theme');
/// await localStorage.clear();
/// ```
library;

import 'package:shared_preferences/shared_preferences.dart';
import '../utils/logger.dart';

/// Servicio de almacenamiento local para datos no sensibles.
/// 
/// Utiliza shared_preferences que persiste datos en:
/// - Android: SharedPreferences
/// - iOS: NSUserDefaults
/// - Web: LocalStorage
/// - Desktop: Archivos locales
class LocalStorage {
  // Singleton pattern
  static final LocalStorage _instance = LocalStorage._internal();
  factory LocalStorage() => _instance;
  LocalStorage._internal();

  /// Instancia de SharedPreferences
  SharedPreferences? _prefs;

  /// Keys predefinidas para la app
  static const String keyThemeMode = 'theme_mode';
  static const String keyNotificationsEnabled = 'notifications_enabled';
  static const String keyLanguage = 'language';
  static const String keyOnboardingCompleted = 'onboarding_completed';
  static const String keyLastSyncTimestamp = 'last_sync_timestamp';
  static const String keyCartItems = 'cart_items';
  static const String keySearchHistory = 'search_history';
  static const String keyFavoriteProducts = 'favorite_products';
  static const String keyActiveRoutineId = 'active_routine_id';
  static const String keyAppVersion = 'app_version';

  /// Inicializar SharedPreferences
  /// 
  /// Debe llamarse al inicio de la app, antes de usar cualquier método.
  Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      AppLogger.i('✅ LocalStorage inicializado correctamente');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error inicializando LocalStorage', e, stackTrace);
      rethrow;
    }
  }

  /// Verificar si está inicializado
  bool get isInitialized => _prefs != null;

  // ==================== STRING ====================

  /// Guardar un String
  Future<bool> saveString(String key, String value) async {
    try {
      if (_prefs == null) {
        throw StateError('LocalStorage no inicializado');
      }
      final result = await _prefs!.setString(key, value);
      AppLogger.d('💾 String guardado: $key');
      return result;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando String: $key', e, stackTrace);
      return false;
    }
  }

  /// Obtener un String
  /// 
  /// Retorna `defaultValue` si la key no existe.
  String? getString(String key, {String? defaultValue}) {
    try {
      return _prefs!.getString(key) ?? defaultValue;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo String: $key', e, stackTrace);
      return defaultValue;
    }
  }

  // ==================== INT ====================

  /// Guardar un Int
  Future<bool> saveInt(String key, int value) async {
    try {
      final result = await _prefs!.setInt(key, value);
      AppLogger.d('💾 Int guardado: $key = $value');
      return result;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando Int: $key', e, stackTrace);
      return false;
    }
  }

  /// Obtener un Int
  /// 
  /// Retorna `defaultValue` si la key no existe.
  int? getInt(String key, {int? defaultValue}) {
    try {
      return _prefs!.getInt(key) ?? defaultValue;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo Int: $key', e, stackTrace);
      return defaultValue;
    }
  }

  // ==================== DOUBLE ====================

  /// Guardar un Double
  Future<bool> saveDouble(String key, double value) async {
    try {
      final result = await _prefs!.setDouble(key, value);
      AppLogger.d('💾 Double guardado: $key = $value');
      return result;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando Double: $key', e, stackTrace);
      return false;
    }
  }

  /// Obtener un Double
  /// 
  /// Retorna `defaultValue` si la key no existe.
  double? getDouble(String key, {double? defaultValue}) {
    try {
      return _prefs!.getDouble(key) ?? defaultValue;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo Double: $key', e, stackTrace);
      return defaultValue;
    }
  }

  // ==================== BOOL ====================

  /// Guardar un Bool
  Future<bool> saveBool(String key, bool value) async {
    try {
      final result = await _prefs!.setBool(key, value);
      AppLogger.d('💾 Bool guardado: $key = $value');
      return result;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando Bool: $key', e, stackTrace);
      return false;
    }
  }

  /// Obtener un Bool
  /// 
  /// Retorna `defaultValue` si la key no existe.
  bool? getBool(String key, {bool? defaultValue}) {
    try {
      return _prefs!.getBool(key) ?? defaultValue;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo Bool: $key', e, stackTrace);
      return defaultValue;
    }
  }

  // ==================== LIST<STRING> ====================

  /// Guardar una lista de Strings
  Future<bool> saveStringList(String key, List<String> value) async {
    try {
      final result = await _prefs!.setStringList(key, value);
      AppLogger.d('💾 StringList guardado: $key (${value.length} items)');
      return result;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando StringList: $key', e, stackTrace);
      return false;
    }
  }

  /// Obtener una lista de Strings
  /// 
  /// Retorna `defaultValue` si la key no existe.
  List<String>? getStringList(String key, {List<String>? defaultValue}) {
    try {
      return _prefs!.getStringList(key) ?? defaultValue;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo StringList: $key', e, stackTrace);
      return defaultValue;
    }
  }

  // ==================== MÉTODOS DE CONFIGURACIÓN ====================

  /// Guardar tema de la app
  Future<bool> saveThemeMode(String mode) async {
    return await saveString(keyThemeMode, mode);
  }

  /// Obtener tema de la app
  String getThemeMode({String defaultMode = 'dark'}) {
    return getString(keyThemeMode, defaultValue: defaultMode) ?? defaultMode;
  }

  /// Guardar estado de notificaciones
  Future<bool> saveNotificationsEnabled(bool enabled) async {
    return await saveBool(keyNotificationsEnabled, enabled);
  }

  /// Obtener estado de notificaciones
  bool getNotificationsEnabled({bool defaultValue = true}) {
    return getBool(keyNotificationsEnabled, defaultValue: defaultValue) ??
        defaultValue;
  }

  /// Guardar idioma de la app
  Future<bool> saveLanguage(String languageCode) async {
    return await saveString(keyLanguage, languageCode);
  }

  /// Obtener idioma de la app
  String getLanguage({String defaultLanguage = 'es'}) {
    return getString(keyLanguage, defaultValue: defaultLanguage) ??
        defaultLanguage;
  }

  /// Marcar onboarding como completado
  Future<bool> setOnboardingCompleted(bool completed) async {
    return await saveBool(keyOnboardingCompleted, completed);
  }

  /// Verificar si onboarding está completado
  bool isOnboardingCompleted() {
    return getBool(keyOnboardingCompleted, defaultValue: false) ?? false;
  }

  /// Guardar timestamp de última sincronización
  Future<bool> saveLastSyncTimestamp(int timestamp) async {
    return await saveInt(keyLastSyncTimestamp, timestamp);
  }

  /// Obtener timestamp de última sincronización
  int? getLastSyncTimestamp() {
    return getInt(keyLastSyncTimestamp);
  }

  /// Guardar ID de rutina activa
  Future<bool> saveActiveRoutineId(int routineId) async {
    return await saveInt(keyActiveRoutineId, routineId);
  }

  /// Obtener ID de rutina activa
  int? getActiveRoutineId() {
    return getInt(keyActiveRoutineId);
  }

  /// Guardar versión de la app
  Future<bool> saveAppVersion(String version) async {
    return await saveString(keyAppVersion, version);
  }

  /// Obtener versión de la app
  String? getAppVersion() {
    return getString(keyAppVersion);
  }

  // ==================== HISTORIAL DE BÚSQUEDA ====================

  /// Agregar término de búsqueda al historial
  Future<bool> addSearchTerm(String term) async {
    try {
      final history = getSearchHistory();
      
      // Eliminar si ya existe (para moverlo al inicio)
      history.remove(term);
      
      // Agregar al inicio
      history.insert(0, term);
      
      // Limitar a 20 términos
      if (history.length > 20) {
        history.removeRange(20, history.length);
      }
      
      return await saveStringList(keySearchHistory, history);
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error agregando término de búsqueda', e, stackTrace);
      return false;
    }
  }

  /// Obtener historial de búsqueda
  List<String> getSearchHistory() {
    return getStringList(keySearchHistory, defaultValue: []) ?? [];
  }

  /// Limpiar historial de búsqueda
  Future<bool> clearSearchHistory() async {
    return await remove(keySearchHistory);
  }

  // ==================== PRODUCTOS FAVORITOS ====================

  /// Agregar producto a favoritos
  Future<bool> addFavoriteProduct(int productId) async {
    try {
      final favorites = getFavoriteProducts();
      
      if (!favorites.contains(productId.toString())) {
        favorites.add(productId.toString());
        return await saveStringList(keyFavoriteProducts, favorites);
      }
      
      return true;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error agregando favorito', e, stackTrace);
      return false;
    }
  }

  /// Eliminar producto de favoritos
  Future<bool> removeFavoriteProduct(int productId) async {
    try {
      final favorites = getFavoriteProducts();
      favorites.remove(productId.toString());
      return await saveStringList(keyFavoriteProducts, favorites);
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error eliminando favorito', e, stackTrace);
      return false;
    }
  }

  /// Obtener lista de productos favoritos (IDs)
  List<String> getFavoriteProducts() {
    return getStringList(keyFavoriteProducts, defaultValue: []) ?? [];
  }

  /// Verificar si un producto es favorito
  bool isFavoriteProduct(int productId) {
    final favorites = getFavoriteProducts();
    return favorites.contains(productId.toString());
  }

  // ==================== MÉTODOS GENERALES ====================

  /// Verificar si existe una key
  bool containsKey(String key) {
    try {
      return _prefs!.containsKey(key);
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error verificando key: $key', e, stackTrace);
      return false;
    }
  }

  /// Obtener todas las keys
  Set<String> getKeys() {
    try {
      return _prefs!.getKeys();
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error obteniendo keys', e, stackTrace);
      return {};
    }
  }

  /// Eliminar una key específica
  Future<bool> remove(String key) async {
    try {
      final result = await _prefs!.remove(key);
      AppLogger.d('🗑️ Key eliminada: $key');
      return result;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error eliminando key: $key', e, stackTrace);
      return false;
    }
  }

  /// Limpiar TODO el almacenamiento local
  /// 
  /// ⚠️ **PRECAUCIÓN:** Esta acción es irreversible
  Future<bool> clear() async {
    try {
      final result = await _prefs!.clear();
      AppLogger.w('⚠️ Todo el almacenamiento local fue eliminado');
      return result;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error limpiando almacenamiento', e, stackTrace);
      return false;
    }
  }

  /// Recargar los valores desde el almacenamiento
  /// 
  /// Útil cuando se modifican valores desde otra parte de la app
  Future<void> reload() async {
    try {
      await _prefs!.reload();
      AppLogger.d('🔄 LocalStorage recargado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error recargando LocalStorage', e, stackTrace);
    }
  }

  // ==================== DIAGNÓSTICO ====================

  /// Obtener información de debug del almacenamiento
  /// 
  /// **Solo para desarrollo - no usar en producción**
  Map<String, dynamic> getDebugInfo() {
    try {
      final keys = getKeys();
      final info = <String, dynamic>{
        'totalKeys': keys.length,
        'keys': keys.toList(),
        'themeMode': getThemeMode(),
        'notificationsEnabled': getNotificationsEnabled(),
        'language': getLanguage(),
        'onboardingCompleted': isOnboardingCompleted(),
        'activeRoutineId': getActiveRoutineId(),
        'searchHistoryCount': getSearchHistory().length,
        'favoritesCount': getFavoriteProducts().length,
      };

      return info;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error obteniendo debug info', e, stackTrace);
      return {'error': e.toString()};
    }
  }

  /// Exportar todos los datos como Map
  /// 
  /// Útil para backup o migración de datos
  Map<String, dynamic> exportAllData() {
    try {
      final keys = getKeys();
      final data = <String, dynamic>{};

      for (final key in keys) {
        final value = _prefs!.get(key);
        data[key] = value;
      }

      AppLogger.d('📦 Datos exportados: ${data.length} items');
      return data;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error exportando datos', e, stackTrace);
      return {};
    }
  }
}
