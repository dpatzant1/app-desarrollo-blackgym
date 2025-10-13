/// Wrapper para flutter_secure_storage que maneja el almacenamiento seguro de datos sensibles.
/// 
/// Este servicio encapsula flutter_secure_storage para:
/// - Almacenar tokens JWT de forma segura
/// - Gestionar credenciales del usuario
/// - Manejar datos sensibles con encriptación nativa del dispositivo
/// 
/// **Uso:**
/// ```dart
/// final secureStorage = SecureStorage();
/// 
/// // Guardar token
/// await secureStorage.saveToken('eyJhbGc...');
/// 
/// // Leer token
/// final token = await secureStorage.getToken();
/// 
/// // Verificar si hay token
/// final hasToken = await secureStorage.hasToken();
/// 
/// // Eliminar token
/// await secureStorage.deleteToken();
/// ```
library;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../utils/logger.dart';

/// Servicio de almacenamiento seguro para datos sensibles.
/// 
/// Utiliza flutter_secure_storage que almacena datos en:
/// - Android: Keystore system
/// - iOS: Keychain
/// - Web/Desktop: Almacenamiento encriptado local
class SecureStorage {
  // Singleton pattern
  static final SecureStorage _instance = SecureStorage._internal();
  factory SecureStorage() => _instance;
  SecureStorage._internal();

  /// Instancia de FlutterSecureStorage con configuración optimizada
  late final FlutterSecureStorage _storage;

  /// Keys para almacenamiento
  static const String _keyToken = 'jwt_token';
  static const String _keyRefreshToken = 'refresh_token';
  static const String _keyUserId = 'user_id';
  static const String _keyUserEmail = 'user_email';
  static const String _keyUserName = 'user_name';

  /// Inicializar el almacenamiento seguro
  /// 
  /// Debe llamarse al inicio de la app, antes de usar cualquier método.
  Future<void> init() async {
    try {
      _storage = const FlutterSecureStorage(
        aOptions: AndroidOptions(
          encryptedSharedPreferences: true,
        ),
        iOptions: IOSOptions(
          accessibility: KeychainAccessibility.first_unlock,
        ),
      );
      AppLogger.i('✅ SecureStorage inicializado correctamente');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error inicializando SecureStorage', e, stackTrace);
      rethrow;
    }
  }

  // ==================== TOKEN JWT ====================

  /// Guardar token JWT
  Future<void> saveToken(String token) async {
    try {
      await _storage.write(key: _keyToken, value: token);
      AppLogger.d('🔐 Token JWT guardado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando token', e, stackTrace);
      rethrow;
    }
  }

  /// Obtener token JWT
  /// 
  /// Retorna `null` si no existe token guardado.
  Future<String?> getToken() async {
    try {
      final token = await _storage.read(key: _keyToken);
      if (token != null) {
        AppLogger.d('🔐 Token JWT leído');
      }
      return token;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo token', e, stackTrace);
      return null;
    }
  }

  /// Verificar si existe token JWT guardado
  Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Eliminar token JWT
  Future<void> deleteToken() async {
    try {
      await _storage.delete(key: _keyToken);
      AppLogger.d('🗑️ Token JWT eliminado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error eliminando token', e, stackTrace);
      rethrow;
    }
  }

  // ==================== REFRESH TOKEN ====================

  /// Guardar refresh token (para renovación automática)
  Future<void> saveRefreshToken(String refreshToken) async {
    try {
      await _storage.write(key: _keyRefreshToken, value: refreshToken);
      AppLogger.d('🔐 Refresh token guardado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando refresh token', e, stackTrace);
      rethrow;
    }
  }

  /// Obtener refresh token
  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: _keyRefreshToken);
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo refresh token', e, stackTrace);
      return null;
    }
  }

  /// Eliminar refresh token
  Future<void> deleteRefreshToken() async {
    try {
      await _storage.delete(key: _keyRefreshToken);
      AppLogger.d('🗑️ Refresh token eliminado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error eliminando refresh token', e, stackTrace);
      rethrow;
    }
  }

  // ==================== DATOS DEL USUARIO ====================

  /// Guardar ID del usuario
  Future<void> saveUserId(int userId) async {
    try {
      await _storage.write(key: _keyUserId, value: userId.toString());
      AppLogger.d('👤 User ID guardado: $userId');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando user ID', e, stackTrace);
      rethrow;
    }
  }

  /// Obtener ID del usuario
  Future<int?> getUserId() async {
    try {
      final userIdStr = await _storage.read(key: _keyUserId);
      if (userIdStr != null) {
        return int.tryParse(userIdStr);
      }
      return null;
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo user ID', e, stackTrace);
      return null;
    }
  }

  /// Guardar email del usuario
  Future<void> saveUserEmail(String email) async {
    try {
      await _storage.write(key: _keyUserEmail, value: email);
      AppLogger.d('📧 Email guardado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando email', e, stackTrace);
      rethrow;
    }
  }

  /// Obtener email del usuario
  Future<String?> getUserEmail() async {
    try {
      return await _storage.read(key: _keyUserEmail);
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo email', e, stackTrace);
      return null;
    }
  }

  /// Guardar nombre del usuario
  Future<void> saveUserName(String name) async {
    try {
      await _storage.write(key: _keyUserName, value: name);
      AppLogger.d('👤 Nombre guardado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando nombre', e, stackTrace);
      rethrow;
    }
  }

  /// Obtener nombre del usuario
  Future<String?> getUserName() async {
    try {
      return await _storage.read(key: _keyUserName);
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo nombre', e, stackTrace);
      return null;
    }
  }

  // ==================== MÉTODOS GENERALES ====================

  /// Guardar cualquier valor de forma segura
  /// 
  /// **Uso:**
  /// ```dart
  /// await secureStorage.write('mi_key', 'valor_secreto');
  /// ```
  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
      AppLogger.d('💾 Dato guardado: $key');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error guardando dato: $key', e, stackTrace);
      rethrow;
    }
  }

  /// Leer cualquier valor guardado
  /// 
  /// **Uso:**
  /// ```dart
  /// final valor = await secureStorage.read('mi_key');
  /// ```
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error leyendo dato: $key', e, stackTrace);
      return null;
    }
  }

  /// Eliminar un valor específico
  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
      AppLogger.d('🗑️ Dato eliminado: $key');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error eliminando dato: $key', e, stackTrace);
      rethrow;
    }
  }

  /// Verificar si existe una key
  Future<bool> containsKey(String key) async {
    try {
      return await _storage.containsKey(key: key);
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error verificando key: $key', e, stackTrace);
      return false;
    }
  }

  /// Obtener todas las keys almacenadas
  Future<List<String>> getAllKeys() async {
    try {
      final all = await _storage.readAll();
      return all.keys.toList();
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error obteniendo todas las keys', e, stackTrace);
      return [];
    }
  }

  // ==================== LIMPIEZA ====================

  /// Eliminar toda la sesión del usuario (logout completo)
  /// 
  /// Elimina: token, refresh token, user ID, email, nombre
  Future<void> clearSession() async {
    try {
      await Future.wait([
        deleteToken(),
        deleteRefreshToken(),
        _storage.delete(key: _keyUserId),
        _storage.delete(key: _keyUserEmail),
        _storage.delete(key: _keyUserName),
      ]);
      AppLogger.i('🧹 Sesión eliminada completamente');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error limpiando sesión', e, stackTrace);
      rethrow;
    }
  }

  /// Eliminar TODO el almacenamiento seguro
  /// 
  /// ⚠️ **PRECAUCIÓN:** Esta acción es irreversible
  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
      AppLogger.w('⚠️ Todo el almacenamiento seguro fue eliminado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error limpiando todo el almacenamiento', e, stackTrace);
      rethrow;
    }
  }

  // ==================== DIAGNÓSTICO ====================

  /// Obtener información de debug del almacenamiento
  /// 
  /// **Solo para desarrollo - no usar en producción**
  Future<Map<String, dynamic>> getDebugInfo() async {
    try {
      final hasTokenValue = await hasToken();
      final userId = await getUserId();
      final email = await getUserEmail();
      final name = await getUserName();
      final allKeys = await getAllKeys();

      return {
        'hasToken': hasTokenValue,
        'userId': userId,
        'email': email,
        'name': name,
        'totalKeys': allKeys.length,
        'keys': allKeys,
      };
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error obteniendo debug info', e, stackTrace);
      return {'error': e.toString()};
    }
  }
}
