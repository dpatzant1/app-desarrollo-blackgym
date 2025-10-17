import 'dart:convert';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/storage/secure_storage.dart';
import '../../core/storage/local_storage.dart';
import '../../core/errors/exceptions.dart';
import '../../core/utils/logger.dart';
import '../models/user.dart';
import '../models/auth_response.dart';

/// 🔐 Servicio de Autenticación
///
/// Maneja todas las operaciones relacionadas con autenticación:
/// - Registro de nuevos usuarios
/// - Inicio de sesión
/// - Cierre de sesión
/// - Gestión de tokens JWT
/// - Persistencia de sesión
class AuthService {
  // Singleton pattern
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // Dependencias
  final ApiClient _apiClient = ApiClient.instance();
  final SecureStorage _secureStorage = SecureStorage();
  final LocalStorage _localStorage = LocalStorage();

  // Keys para storage
  static const String _userKey = 'current_user';
  static const String _tokenKey = 'auth_token';
  static const String _isLoggedInKey = 'is_logged_in';

  /// 📝 Registrar nuevo usuario
  Future<AuthResponse> register({
    required String nombre,
    required String email,
    required String password,
    String? objetivo,
    double? peso,
    double? altura,
  }) async {
    try {
      AppLogger.i('🔐 AuthService: Iniciando registro para email: $email');

      // Validar datos antes de enviar
      if (nombre.isEmpty) {
        throw AppException(message: 'El nombre es obligatorio');
      }
      if (email.isEmpty || !_isValidEmail(email)) {
        throw AppException(message: 'El email no es válido');
      }
      if (password.isEmpty || password.length < 6) {
        throw AppException(
          message: 'La contraseña debe tener al menos 6 caracteres',
        );
      }

      // Preparar datos del request
      final Map<String, dynamic> data = {
        'nombre': nombre,
        'email': email,
        'password': password,
      };

      if (objetivo != null && objetivo.isNotEmpty) data['objetivo'] = objetivo;
      if (peso != null) data['peso'] = peso;
      if (altura != null) data['altura'] = altura;

      // Hacer request al backend
      final response = await _apiClient.post(ApiEndpoints.registro, data: data);
      AppLogger.i('✅ AuthService: Registro exitoso');

      // Parsear respuesta
      final authResponse = AuthResponse.fromJson(response.data['data']);

      // Guardar sesión automáticamente
      await saveSession(token: authResponse.token, user: authResponse.usuario);
      AppLogger.i('💾 AuthService: Sesión guardada después del registro');

      return authResponse;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthService: Error en registro', e, stackTrace);
      throw AppException(
        message: 'Error al registrar usuario: ${e.toString()}',
      );
    }
  }

  /// 🔑 Iniciar sesión
  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      AppLogger.i('🔐 AuthService: Iniciando login para email: $email');

      if (email.isEmpty || !_isValidEmail(email)) {
        throw AppException(message: 'El email no es válido');
      }
      if (password.isEmpty) {
        throw AppException(message: 'La contraseña es obligatoria');
      }

      final response = await _apiClient.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );
      AppLogger.i('✅ AuthService: Login exitoso');

      final authResponse = AuthResponse.fromJson(response.data['data']);

      await saveSession(token: authResponse.token, user: authResponse.usuario);
      AppLogger.i('💾 AuthService: Sesión guardada después del login');

      return authResponse;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthService: Error en login', e, stackTrace);
      throw AppException(message: 'Error al iniciar sesión: ${e.toString()}');
    }
  }

  /// 🚪 Cerrar sesión
  Future<void> logout() async {
    try {
      AppLogger.i('🚪 AuthService: Cerrando sesión');
      await clearSession();
      AppLogger.i('✅ AuthService: Sesión cerrada exitosamente');
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthService: Error al cerrar sesión', e, stackTrace);
      await _forceCleanSession();
      rethrow;
    }
  }

  /// 👤 Obtener usuario actual
  Future<User?> getCurrentUser() async {
    try {
      final userJson = await _localStorage.getString(_userKey);

      if (userJson == null) {
        AppLogger.d('📭 AuthService: No hay usuario en sesión');
        return null;
      }

      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      final user = User.fromJson(userMap);
      AppLogger.d('👤 AuthService: Usuario recuperado: ${user.nombre}');
      return user;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ AuthService: Error al obtener usuario actual',
        e,
        stackTrace,
      );
      return null;
    }
  }

  /// 🎟️ Obtener token JWT
  Future<String?> getToken() async {
    try {
      final token = await _secureStorage.read(_tokenKey);

      if (token == null) {
        AppLogger.d('📭 AuthService: No hay token almacenado');
        return null;
      }

      AppLogger.d('🎟️ AuthService: Token recuperado');
      return token;
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthService: Error al obtener token', e, stackTrace);
      return null;
    }
  }

  /// ✅ Verificar si hay sesión activa
  Future<bool> isLoggedIn() async {
    try {
      final isLoggedIn = await _localStorage.getBool(_isLoggedInKey) ?? false;

      if (!isLoggedIn) {
        AppLogger.d('❌ AuthService: No hay sesión activa (flag)');
        return false;
      }

      final token = await getToken();
      if (token == null || token.isEmpty) {
        AppLogger.d('❌ AuthService: No hay token válido');
        await clearSession();
        return false;
      }

      final user = await getCurrentUser();
      if (user == null) {
        AppLogger.d('❌ AuthService: No hay usuario válido');
        await clearSession();
        return false;
      }

      AppLogger.d('✅ AuthService: Sesión activa verificada');
      return true;
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthService: Error al verificar sesión', e, stackTrace);
      return false;
    }
  }

  /// 💾 Guardar sesión
  Future<void> saveSession({required String token, required User user}) async {
    try {
      AppLogger.i(
        '💾 AuthService: Guardando sesión para usuario: ${user.nombre}',
      );

      await _secureStorage.write(_tokenKey, token);
      AppLogger.d('🔐 Token guardado en secure storage');

      // Verificar que el token se guardó correctamente
      final tokenGuardado = await _secureStorage.read(_tokenKey);
      if (tokenGuardado == null || tokenGuardado.isEmpty) {
        AppLogger.e('❌ ERROR CRÍTICO: Token NO se guardó en SecureStorage');
        throw AppException(message: 'Error al guardar credenciales');
      } else {
        final preview = tokenGuardado.length > 30
            ? '${tokenGuardado.substring(0, 30)}...'
            : tokenGuardado;
        AppLogger.i('✅ Token verificado: $preview');
      }

      final userJson = jsonEncode(user.toJson());
      await _localStorage.saveString(_userKey, userJson);
      AppLogger.d('👤 Usuario guardado en local storage');

      await _localStorage.saveBool(_isLoggedInKey, true);
      AppLogger.d('✅ Flag de sesión activa guardado');

      AppLogger.i('✅ AuthService: Sesión guardada exitosamente');
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthService: Error al guardar sesión', e, stackTrace);
      throw AppException(message: 'Error al guardar la sesión');
    }
  }

  /// 🧹 Limpiar sesión
  Future<void> clearSession() async {
    try {
      AppLogger.i('🧹 AuthService: Limpiando sesión');

      await _secureStorage.delete(_tokenKey);
      AppLogger.d('🔐 Token eliminado');

      await _localStorage.remove(_userKey);
      AppLogger.d('👤 Usuario eliminado');

      await _localStorage.saveBool(_isLoggedInKey, false);
      AppLogger.d('❌ Flag de sesión inactiva');

      AppLogger.i('✅ AuthService: Sesión limpiada exitosamente');
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthService: Error al limpiar sesión', e, stackTrace);
      throw AppException(message: 'Error al limpiar la sesión');
    }
  }

  /// 🔄 Actualizar token
  Future<void> updateToken(String newToken) async {
    try {
      AppLogger.i('🔄 AuthService: Actualizando token');
      await _secureStorage.write(_tokenKey, newToken);
      AppLogger.i('✅ AuthService: Token actualizado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthService: Error al actualizar token', e, stackTrace);
      throw AppException(message: 'Error al actualizar el token');
    }
  }

  /// 🔄 Actualizar usuario
  Future<void> updateUser(User user) async {
    try {
      AppLogger.i('🔄 AuthService: Actualizando usuario: ${user.nombre}');
      final userJson = jsonEncode(user.toJson());
      await _localStorage.saveString(_userKey, userJson);
      AppLogger.i('✅ AuthService: Usuario actualizado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthService: Error al actualizar usuario', e, stackTrace);
      throw AppException(message: 'Error al actualizar el usuario');
    }
  }

  // ========== MÉTODOS PRIVADOS ==========

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  Future<void> _forceCleanSession() async {
    try {
      await _secureStorage.delete(_tokenKey);
      await _localStorage.remove(_userKey);
      await _localStorage.saveBool(_isLoggedInKey, false);
    } catch (e) {
      AppLogger.e('❌ Error en limpieza forzada', e);
    }
  }
}
