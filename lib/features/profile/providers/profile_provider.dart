import 'package:flutter/foundation.dart';
import 'dart:convert';
import '../../../core/utils/logger.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/storage/local_storage.dart';
import '../../../shared/models/user.dart';
import '../../../shared/models/app_settings.dart';
import '../../../shared/services/profile_service.dart';
import '../../../shared/services/auth_service.dart';

/// 📊 Estados del ProfileProvider
enum ProfileState { initial, loading, loaded, error, updating }

/// 👤 Provider del Perfil de Usuario
///
/// Gestiona el estado del perfil del usuario y sus configuraciones.
/// Incluye:
/// - Datos del usuario actual
/// - Configuraciones de la app
/// - Métodos CRUD del perfil
/// - Sincronización con AuthProvider
class ProfileProvider with ChangeNotifier {
  // Singleton pattern para ProfileService y AuthService
  final ProfileService _profileService = ProfileService();
  final AuthService _authService = AuthService();
  final LocalStorage _localStorage = LocalStorage();

  // Estado
  ProfileState _state = ProfileState.initial;
  String? _errorMessage;

  // Datos del usuario
  User? _user;

  // Configuraciones de la app
  AppSettings _settings = AppSettings.defaults();

  // ============================================================================
  // GETTERS
  // ============================================================================

  /// Estado actual del provider
  ProfileState get state => _state;

  /// Usuario actual
  User? get user => _user;

  /// Configuraciones de la app
  AppSettings get settings => _settings;

  /// Mensaje de error (si existe)
  String? get errorMessage => _errorMessage;

  /// Verifica si está cargando
  bool get isLoading => _state == ProfileState.loading;

  /// Verifica si está actualizando
  bool get isUpdating => _state == ProfileState.updating;

  /// Verifica si hay error
  bool get hasError => _state == ProfileState.error;

  /// Verifica si hay datos cargados
  bool get hasData => _user != null;

  /// Verifica si el usuario tiene datos fitness completos
  bool get hasFitnessData => _user?.hasFitnessData ?? false;

  /// Obtiene el IMC del usuario (si tiene datos)
  double? get imc => _user?.imc;

  /// Iniciales del nombre para avatar
  String get initials {
    if (_user == null || _user!.nombre.isEmpty) return '?';
    final parts = _user!.nombre.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return _user!.nombre[0].toUpperCase();
  }

  // ============================================================================
  // MÉTODOS DE CARGA
  // ============================================================================

  /// 📥 Cargar perfil del usuario
  ///
  /// Intenta obtener el perfil desde el backend.
  /// Si falla, intenta obtenerlo desde storage local.
  Future<void> cargarPerfil({bool forzarRecarga = false}) async {
    try {
      // Si ya está cargando, no hacer nada
      if (_state == ProfileState.loading && !forzarRecarga) {
        return;
      }

      AppLogger.i('👤 ProfileProvider: Cargando perfil del usuario');

      _state = ProfileState.loading;
      _errorMessage = null;
      notifyListeners();

      // Intentar obtener perfil del backend
      try {
        _user = await _profileService.getPerfil();
        AppLogger.i('✅ ProfileProvider: Perfil cargado desde backend');
      } on AppException catch (e) {
        AppLogger.w(
          '⚠️ ProfileProvider: Error al cargar desde backend, intentando storage local',
        );
        // Si falla, intentar desde storage local
        _user = await _authService.getCurrentUser();
        if (_user == null) {
          throw e; // Re-lanzar error si tampoco hay en storage
        }
        AppLogger.i('✅ ProfileProvider: Perfil cargado desde storage local');
      }

      _state = ProfileState.loaded;
      notifyListeners();
    } on UnauthorizedException catch (e) {
      AppLogger.e('❌ ProfileProvider: Sesión expirada', e);
      _state = ProfileState.error;
      _errorMessage = e.message;
      notifyListeners();
      // El AuthProvider manejará el logout
    } on AppException catch (e) {
      AppLogger.e('❌ ProfileProvider: Error al cargar perfil', e);
      _state = ProfileState.error;
      _errorMessage = e.message;
      notifyListeners();
    } catch (e, stackTrace) {
      AppLogger.e('❌ ProfileProvider: Error inesperado', e, stackTrace);
      _state = ProfileState.error;
      _errorMessage = 'Error al cargar el perfil. Intenta nuevamente.';
      notifyListeners();
    }
  }

  /// ⚙️ Cargar configuraciones de la app
  ///
  /// Lee las configuraciones desde LocalStorage
  Future<void> cargarConfiguraciones() async {
    try {
      AppLogger.i('⚙️ ProfileProvider: Cargando configuraciones');

      final settingsJson = _localStorage.getString('app_settings');

      if (settingsJson != null && settingsJson.isNotEmpty) {
        final settingsMap = jsonDecode(settingsJson) as Map<String, dynamic>;
        _settings = AppSettings.fromJson(settingsMap);
        AppLogger.i('✅ ProfileProvider: Configuraciones cargadas');
      } else {
        _settings = AppSettings.defaults();
        AppLogger.i('✅ ProfileProvider: Usando configuraciones por defecto');
      }

      notifyListeners();
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProfileProvider: Error al cargar configuraciones',
        e,
        stackTrace,
      );
      _settings = AppSettings.defaults();
      notifyListeners();
    }
  }

  // ============================================================================
  // MÉTODOS DE ACTUALIZACIÓN DE PERFIL
  // ============================================================================

  /// ✏️ Actualizar información personal
  ///
  /// Actualiza nombre y/o email del usuario
  Future<bool> actualizarPerfil({String? nombre, String? email}) async {
    try {
      AppLogger.i('👤 ProfileProvider: Actualizando perfil');

      _state = ProfileState.updating;
      _errorMessage = null;
      notifyListeners();

      // Llamar al servicio
      final updatedUser = await _profileService.actualizarPerfil(
        nombre: nombre,
        email: email,
      );

      // Actualizar usuario local
      _user = updatedUser;

      // Actualizar también en AuthService storage
      await _authService.updateUser(updatedUser);

      _state = ProfileState.loaded;
      notifyListeners();

      AppLogger.i('✅ ProfileProvider: Perfil actualizado exitosamente');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ ProfileProvider: Error al actualizar perfil', e);
      _state = ProfileState.error;
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } catch (e, stackTrace) {
      AppLogger.e('❌ ProfileProvider: Error inesperado', e, stackTrace);
      _state = ProfileState.error;
      _errorMessage = 'Error al actualizar el perfil. Intenta nuevamente.';
      notifyListeners();
      return false;
    }
  }

  /// 💪 Actualizar datos fitness
  ///
  /// Actualiza objetivo, peso y/o altura del usuario
  Future<bool> actualizarDatosFitness({
    String? objetivo,
    double? peso,
    double? altura,
  }) async {
    try {
      AppLogger.i('👤 ProfileProvider: Actualizando datos fitness');

      _state = ProfileState.updating;
      _errorMessage = null;
      notifyListeners();

      // Llamar al servicio
      final updatedUser = await _profileService.actualizarDatosFitness(
        objetivo: objetivo,
        peso: peso,
        altura: altura,
      );

      // Actualizar usuario local
      _user = updatedUser;

      // Actualizar también en AuthService storage
      await _authService.updateUser(updatedUser);

      _state = ProfileState.loaded;
      notifyListeners();

      AppLogger.i('✅ ProfileProvider: Datos fitness actualizados exitosamente');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ ProfileProvider: Error al actualizar datos fitness', e);
      _state = ProfileState.error;
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } catch (e, stackTrace) {
      AppLogger.e('❌ ProfileProvider: Error inesperado', e, stackTrace);
      _state = ProfileState.error;
      _errorMessage =
          'Error al actualizar los datos fitness. Intenta nuevamente.';
      notifyListeners();
      return false;
    }
  }

  /// 🔒 Cambiar contraseña
  ///
  /// Cambia la contraseña del usuario
  Future<bool> cambiarPassword({
    required String passwordActual,
    required String passwordNueva,
  }) async {
    try {
      AppLogger.i('👤 ProfileProvider: Cambiando contraseña');

      _state = ProfileState.updating;
      _errorMessage = null;
      notifyListeners();

      // Llamar al servicio
      await _profileService.cambiarPassword(
        passwordActual: passwordActual,
        passwordNueva: passwordNueva,
      );

      _state = ProfileState.loaded;
      notifyListeners();

      AppLogger.i('✅ ProfileProvider: Contraseña cambiada exitosamente');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ ProfileProvider: Error al cambiar contraseña', e);
      _state = ProfileState.error;
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } catch (e, stackTrace) {
      AppLogger.e('❌ ProfileProvider: Error inesperado', e, stackTrace);
      _state = ProfileState.error;
      _errorMessage = 'Error al cambiar la contraseña. Intenta nuevamente.';
      notifyListeners();
      return false;
    }
  }

  /// ⚠️ Eliminar cuenta (BONUS)
  ///
  /// Elimina permanentemente la cuenta del usuario
  Future<bool> eliminarCuenta({required String password}) async {
    try {
      AppLogger.i('👤 ProfileProvider: Eliminando cuenta (CRÍTICO)');

      _state = ProfileState.updating;
      _errorMessage = null;
      notifyListeners();

      // Llamar al servicio
      await _profileService.eliminarCuenta(password: password);

      // Limpiar datos locales
      _user = null;
      _state = ProfileState.initial;
      notifyListeners();

      AppLogger.i('✅ ProfileProvider: Cuenta eliminada exitosamente');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ ProfileProvider: Error al eliminar cuenta', e);
      _state = ProfileState.error;
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } catch (e, stackTrace) {
      AppLogger.e('❌ ProfileProvider: Error inesperado', e, stackTrace);
      _state = ProfileState.error;
      _errorMessage = 'Error al eliminar la cuenta. Intenta nuevamente.';
      notifyListeners();
      return false;
    }
  }

  // ============================================================================
  // MÉTODOS DE CONFIGURACIÓN
  // ============================================================================

  /// 💾 Guardar configuraciones
  ///
  /// Guarda las configuraciones en LocalStorage
  Future<void> guardarConfiguraciones(AppSettings newSettings) async {
    try {
      AppLogger.i('⚙️ ProfileProvider: Guardando configuraciones');

      _settings = newSettings;

      final settingsJson = jsonEncode(newSettings.toJson());
      await _localStorage.saveString('app_settings', settingsJson);

      notifyListeners();
      AppLogger.i('✅ ProfileProvider: Configuraciones guardadas');
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProfileProvider: Error al guardar configuraciones',
        e,
        stackTrace,
      );
    }
  }

  /// 🔔 Actualizar configuración de notificaciones
  Future<void> actualizarNotificaciones(bool enabled) async {
    final newSettings = _settings.copyWith(notificationsEnabled: enabled);
    await guardarConfiguraciones(newSettings);
  }

  /// 🌙 Actualizar tema
  Future<void> actualizarTema(String theme) async {
    final newSettings = _settings.copyWith(theme: theme);
    await guardarConfiguraciones(newSettings);
  }

  /// 🌍 Actualizar idioma
  Future<void> actualizarIdioma(String language) async {
    final newSettings = _settings.copyWith(language: language);
    await guardarConfiguraciones(newSettings);
  }

  /// ✅ Marcar onboarding como completado
  Future<void> completarOnboarding() async {
    final newSettings = _settings.copyWith(showOnboarding: false);
    await guardarConfiguraciones(newSettings);
  }

  // ============================================================================
  // MÉTODOS AUXILIARES
  // ============================================================================

  /// 🔄 Actualizar usuario desde AuthProvider
  ///
  /// Sincroniza el usuario cuando se actualiza en AuthProvider
  void actualizarUsuarioDesdeAuth(User? user) {
    _user = user;
    if (_user != null) {
      _state = ProfileState.loaded;
    } else {
      _state = ProfileState.initial;
    }
    notifyListeners();
  }

  /// 🧹 Limpiar error
  void clearError() {
    _errorMessage = null;
    if (_state == ProfileState.error) {
      _state = _user != null ? ProfileState.loaded : ProfileState.initial;
    }
    notifyListeners();
  }

  /// 🗑️ Limpiar datos (logout)
  void clear() {
    _user = null;
    _state = ProfileState.initial;
    _errorMessage = null;
    _settings = AppSettings.defaults();
    notifyListeners();
  }
}
