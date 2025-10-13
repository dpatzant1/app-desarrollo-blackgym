import 'package:flutter/foundation.dart';
import '../../../shared/models/user.dart';
import '../../../shared/services/auth_service.dart';
import '../../../core/utils/logger.dart';
import '../../../core/errors/exceptions.dart';

/// 🔐 Estado de Autenticación
enum AuthState {
  /// Estado inicial, verificando sesión
  initial,

  /// Usuario autenticado
  authenticated,

  /// Usuario no autenticado
  unauthenticated,

  /// Cargando (login, registro, verificación)
  loading,

  /// Error en autenticación
  error,
}

/// 🔐 Provider de Autenticación
/// 
/// Maneja el estado de autenticación de la aplicación usando Provider.
/// Proporciona métodos para login, registro, logout y verificación de sesión.
/// 
/// Estados posibles:
/// - initial: Verificando si hay sesión guardada
/// - authenticated: Usuario con sesión activa
/// - unauthenticated: Sin sesión activa
/// - loading: Operación en progreso
/// - error: Error en la operación
class AuthProvider with ChangeNotifier {
  // Servicio de autenticación
  final AuthService _authService = AuthService();

  // Estado actual
  AuthState _state = AuthState.initial;
  
  // Usuario actual (null si no está autenticado)
  User? _currentUser;
  
  // Mensaje de error (null si no hay error)
  String? _errorMessage;
  
  // Token JWT (null si no está autenticado)
  String? _token;

  // ========== GETTERS ==========

  /// Estado actual de autenticación
  AuthState get state => _state;

  /// Usuario actual (null si no autenticado)
  User? get currentUser => _currentUser;

  /// Mensaje de error (null si no hay error)
  String? get errorMessage => _errorMessage;

  /// Token JWT (null si no autenticado)
  String? get token => _token;

  /// ¿Está autenticado?
  bool get isAuthenticated => _state == AuthState.authenticated;

  /// ¿Está cargando?
  bool get isLoading => _state == AuthState.loading;

  /// ¿Hay error?
  bool get hasError => _state == AuthState.error;

  /// ¿Es estado inicial?
  bool get isInitial => _state == AuthState.initial;

  // ========== MÉTODOS PÚBLICOS ==========

  /// 🔍 Verificar sesión al iniciar la app
  /// 
  /// Verifica si hay una sesión guardada y restaura el estado.
  /// Debe llamarse al iniciar la app.
  Future<void> checkAuth() async {
    try {
      AppLogger.i('🔍 AuthProvider: Verificando sesión...');
      
      _setState(AuthState.loading);

      // Verificar si hay sesión guardada
      final isLoggedIn = await _authService.isLoggedIn();

      if (isLoggedIn) {
        // Recuperar usuario y token
        _currentUser = await _authService.getCurrentUser();
        _token = await _authService.getToken();

        if (_currentUser != null && _token != null) {
          _setState(AuthState.authenticated);
          AppLogger.i('✅ AuthProvider: Sesión restaurada - Usuario: ${_currentUser!.nombre}');
        } else {
          // Sesión inconsistente, limpiar
          await _authService.clearSession();
          _setState(AuthState.unauthenticated);
          AppLogger.w('⚠️ AuthProvider: Sesión inconsistente, limpiada');
        }
      } else {
        _setState(AuthState.unauthenticated);
        AppLogger.i('📭 AuthProvider: No hay sesión activa');
      }
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthProvider: Error verificando sesión', e, stackTrace);
      _setState(AuthState.unauthenticated);
    }
  }

  /// 🔑 Iniciar sesión
  /// 
  /// Autentica al usuario con email y contraseña.
  /// 
  /// Retorna true si el login fue exitoso, false en caso contrario.
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      AppLogger.i('🔑 AuthProvider: Iniciando login...');
      
      _setState(AuthState.loading);
      _errorMessage = null;

      // Llamar al servicio de autenticación
      final authResponse = await _authService.login(
        email: email,
        password: password,
      );

      // Actualizar estado con los datos del usuario
      _currentUser = authResponse.usuario;
      _token = authResponse.token;
      _setState(AuthState.authenticated);

      AppLogger.i('✅ AuthProvider: Login exitoso - Usuario: ${_currentUser!.nombre}');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ AuthProvider: Error en login', e);
      _errorMessage = e.message;
      _setState(AuthState.error);
      
      // Volver a unauthenticated después de 3 segundos
      Future.delayed(const Duration(seconds: 3), () {
        if (_state == AuthState.error) {
          _setState(AuthState.unauthenticated);
        }
      });
      
      return false;
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthProvider: Error inesperado en login', e, stackTrace);
      _errorMessage = 'Error al iniciar sesión: ${e.toString()}';
      _setState(AuthState.error);
      
      Future.delayed(const Duration(seconds: 3), () {
        if (_state == AuthState.error) {
          _setState(AuthState.unauthenticated);
        }
      });
      
      return false;
    }
  }

  /// 📝 Registrar nuevo usuario
  /// 
  /// Crea una nueva cuenta de usuario.
  /// 
  /// Retorna true si el registro fue exitoso, false en caso contrario.
  Future<bool> register({
    required String nombre,
    required String email,
    required String password,
    String? objetivo,
    double? peso,
    double? altura,
  }) async {
    try {
      AppLogger.i('📝 AuthProvider: Iniciando registro...');
      
      _setState(AuthState.loading);
      _errorMessage = null;

      // Llamar al servicio de autenticación
      final authResponse = await _authService.register(
        nombre: nombre,
        email: email,
        password: password,
        objetivo: objetivo,
        peso: peso,
        altura: altura,
      );

      // Actualizar estado con los datos del usuario
      _currentUser = authResponse.usuario;
      _token = authResponse.token;
      _setState(AuthState.authenticated);

      AppLogger.i('✅ AuthProvider: Registro exitoso - Usuario: ${_currentUser!.nombre}');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ AuthProvider: Error en registro', e);
      _errorMessage = e.message;
      _setState(AuthState.error);
      
      // Volver a unauthenticated después de 3 segundos
      Future.delayed(const Duration(seconds: 3), () {
        if (_state == AuthState.error) {
          _setState(AuthState.unauthenticated);
        }
      });
      
      return false;
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthProvider: Error inesperado en registro', e, stackTrace);
      _errorMessage = 'Error al registrar usuario: ${e.toString()}';
      _setState(AuthState.error);
      
      Future.delayed(const Duration(seconds: 3), () {
        if (_state == AuthState.error) {
          _setState(AuthState.unauthenticated);
        }
      });
      
      return false;
    }
  }

  /// 🚪 Cerrar sesión
  /// 
  /// Cierra la sesión del usuario actual y limpia todos los datos.
  Future<void> logout() async {
    try {
      AppLogger.i('🚪 AuthProvider: Cerrando sesión...');
      
      _setState(AuthState.loading);

      // Llamar al servicio de autenticación
      await _authService.logout();

      // Limpiar estado local
      _currentUser = null;
      _token = null;
      _errorMessage = null;
      _setState(AuthState.unauthenticated);

      AppLogger.i('✅ AuthProvider: Sesión cerrada exitosamente');
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthProvider: Error al cerrar sesión', e, stackTrace);
      
      // Aun con error, limpiar estado local
      _currentUser = null;
      _token = null;
      _errorMessage = 'Error al cerrar sesión';
      _setState(AuthState.unauthenticated);
    }
  }

  /// 🔄 Actualizar usuario
  /// 
  /// Actualiza los datos del usuario actual.
  /// Útil después de editar perfil.
  Future<void> updateUser(User updatedUser) async {
    try {
      AppLogger.i('🔄 AuthProvider: Actualizando usuario...');

      // Actualizar en el servicio
      await _authService.updateUser(updatedUser);

      // Actualizar en el provider
      _currentUser = updatedUser;
      notifyListeners();

      AppLogger.i('✅ AuthProvider: Usuario actualizado');
    } catch (e, stackTrace) {
      AppLogger.e('❌ AuthProvider: Error actualizando usuario', e, stackTrace);
      throw AppException(message: 'Error al actualizar usuario');
    }
  }

  /// 🧹 Limpiar error
  /// 
  /// Limpia el mensaje de error y vuelve al estado anterior.
  void clearError() {
    if (_state == AuthState.error) {
      _errorMessage = null;
      _setState(AuthState.unauthenticated);
      AppLogger.d('🧹 AuthProvider: Error limpiado');
    }
  }

  // ========== MÉTODOS PRIVADOS ==========

  /// Cambiar estado y notificar listeners
  void _setState(AuthState newState) {
    _state = newState;
    notifyListeners();
    AppLogger.d('🔄 AuthProvider: Estado cambiado a: $newState');
  }

  /// Override toString para debugging
  @override
  String toString() {
    return 'AuthProvider(state: $_state, user: ${_currentUser?.nombre ?? 'null'}, hasError: $hasError)';
  }
}
