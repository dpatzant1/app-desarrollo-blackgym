import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/errors/exceptions.dart';
import '../../core/utils/logger.dart';
import '../models/user.dart';

/// 👤 Servicio de Perfil de Usuario
///
/// Maneja todas las operaciones relacionadas con el perfil del usuario:
/// - Obtener datos del perfil
/// - Actualizar información personal
/// - Actualizar datos fitness
/// - Cambiar contraseña
/// - Eliminar cuenta
class ProfileService {
  // Singleton pattern
  static final ProfileService _instance = ProfileService._internal();
  factory ProfileService() => _instance;
  ProfileService._internal();

  // Dependencias
  final ApiClient _apiClient = ApiClient.instance();

  /// 👤 Obtener perfil del usuario autenticado
  ///
  /// Requiere token JWT válido
  /// Retorna los datos actualizados del usuario
  Future<User> getPerfil() async {
    try {
      AppLogger.i('👤 ProfileService: Obteniendo perfil del usuario');

      final response = await _apiClient.get(ApiEndpoints.perfil);

      AppLogger.d(
        '👤 ProfileService: Respuesta recibida: ${response.statusCode}',
      );

      final data = response.data as Map<String, dynamic>;

      if (data['success'] == true && data['data'] != null) {
        // El backend retorna: { success: true, data: { usuario: {...}, estadisticas: {...} } }
        final usuarioData = data['data']['usuario'] ?? data['data'];
        final user = User.fromJson(usuarioData);
        AppLogger.i(
          '✅ ProfileService: Perfil obtenido exitosamente: ${user.nombre}',
        );
        return user;
      } else {
        throw ServerException(
          message: data['message'] ?? 'Error al obtener perfil',
        );
      }
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProfileService: Error inesperado obteniendo perfil',
        e,
        stackTrace,
      );
      throw ServerException(
        message: 'Error al obtener el perfil. Intenta nuevamente.',
      );
    }
  }

  /// ✏️ Actualizar información personal del perfil
  ///
  /// Permite actualizar: nombre, email
  /// Al menos un campo debe ser proporcionado
  Future<User> actualizarPerfil({String? nombre, String? email}) async {
    try {
      AppLogger.i('👤 ProfileService: Actualizando perfil');

      // Validar que al menos un campo fue proporcionado
      if (nombre == null && email == null) {
        throw ValidationException(
          message: 'Debes proporcionar al menos un campo para actualizar',
        );
      }

      // Validar nombre
      if (nombre != null && nombre.trim().isEmpty) {
        throw ValidationException(message: 'El nombre no puede estar vacío');
      }

      // Validar email
      if (email != null) {
        if (email.trim().isEmpty) {
          throw ValidationException(message: 'El email no puede estar vacío');
        }
        if (!_isValidEmail(email)) {
          throw ValidationException(message: 'El email no es válido');
        }
      }

      // Preparar body solo con los campos proporcionados
      final Map<String, dynamic> requestBody = {};
      if (nombre != null) requestBody['nombre'] = nombre.trim();
      if (email != null) requestBody['email'] = email.trim().toLowerCase();

      AppLogger.d('👤 ProfileService: Datos a actualizar: $requestBody');

      final response = await _apiClient.put(
        ApiEndpoints.actualizarPerfil,
        data: requestBody,
      );

      AppLogger.d(
        '👤 ProfileService: Respuesta recibida: ${response.statusCode}',
      );
      AppLogger.d(
        '👤 ProfileService: Respuesta completa: ${response.data}',
      );

      final data = response.data as Map<String, dynamic>;

      AppLogger.d('👤 ProfileService: success = ${data['success']}');
      AppLogger.d('👤 ProfileService: data = ${data['data']}');
      AppLogger.d('👤 ProfileService: message = ${data['message']}');

      if (data['success'] == true && data['data'] != null) {
        // El backend retorna: { success: true, data: { usuario: {...} } }
        final usuarioData = data['data']['usuario'] ?? data['data'];
        final user = User.fromJson(usuarioData);
        AppLogger.i('✅ ProfileService: Perfil actualizado exitosamente');
        return user;
      } else {
        throw ServerException(
          message: data['message'] ?? 'Error al actualizar perfil',
        );
      }
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProfileService: Error inesperado actualizando perfil',
        e,
        stackTrace,
      );
      throw ServerException(
        message: 'Error al actualizar el perfil. Intenta nuevamente.',
      );
    }
  }

  /// 💪 Actualizar datos fitness del usuario
  ///
  /// Permite actualizar: objetivo, peso, altura
  /// Al menos un campo debe ser proporcionado
  Future<User> actualizarDatosFitness({
    String? objetivo,
    double? peso,
    double? altura,
  }) async {
    try {
      AppLogger.i('👤 ProfileService: Actualizando datos fitness');

      // Validar que al menos un campo fue proporcionado
      if (objetivo == null && peso == null && altura == null) {
        throw ValidationException(
          message:
              'Debes proporcionar al menos un dato fitness para actualizar',
        );
      }

      // Validar objetivo
      if (objetivo != null && objetivo.trim().isEmpty) {
        throw ValidationException(message: 'El objetivo no puede estar vacío');
      }

      // Validar peso (1 - 500 kg)
      if (peso != null && (peso < 1 || peso > 500)) {
        throw ValidationException(
          message: 'El peso debe estar entre 1 y 500 kg',
        );
      }

      // Validar altura (0.5 - 3 m)
      if (altura != null && (altura < 0.5 || altura > 3)) {
        throw ValidationException(
          message: 'La altura debe estar entre 0.5 y 3 metros',
        );
      }

      // Preparar body solo con los campos proporcionados
      final Map<String, dynamic> requestBody = {};
      if (objetivo != null) requestBody['objetivo'] = objetivo.trim();
      if (peso != null) requestBody['peso'] = peso;
      if (altura != null) requestBody['altura'] = altura;

      AppLogger.d(
        '👤 ProfileService: Datos fitness a actualizar: $requestBody',
      );

      final response = await _apiClient.put(
        ApiEndpoints.actualizarDatosFitness,
        data: requestBody,
      );

      AppLogger.d(
        '👤 ProfileService: Respuesta recibida: ${response.statusCode}',
      );

      final data = response.data as Map<String, dynamic>;

      if (data['success'] == true && data['data'] != null) {
        // El backend retorna: { success: true, data: { usuario: {...} } }
        final usuarioData = data['data']['usuario'] ?? data['data'];
        final user = User.fromJson(usuarioData);
        AppLogger.i(
          '✅ ProfileService: Datos fitness actualizados exitosamente',
        );
        return user;
      } else {
        throw ServerException(
          message: data['message'] ?? 'Error al actualizar datos fitness',
        );
      }
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProfileService: Error inesperado actualizando datos fitness',
        e,
        stackTrace,
      );
      throw ServerException(
        message: 'Error al actualizar los datos fitness. Intenta nuevamente.',
      );
    }
  }

  /// 🔒 Cambiar contraseña del usuario
  ///
  /// Requiere la contraseña actual y la nueva contraseña
  /// Ambas son obligatorias
  Future<void> cambiarPassword({
    required String passwordActual,
    required String passwordNueva,
  }) async {
    try {
      AppLogger.i('👤 ProfileService: Cambiando contraseña');

      // Validaciones
      if (passwordActual.trim().isEmpty) {
        throw ValidationException(
          message: 'La contraseña actual es obligatoria',
        );
      }

      if (passwordNueva.trim().isEmpty) {
        throw ValidationException(
          message: 'La nueva contraseña es obligatoria',
        );
      }

      if (passwordNueva.length < 6) {
        throw ValidationException(
          message: 'La nueva contraseña debe tener al menos 6 caracteres',
        );
      }

      if (passwordActual == passwordNueva) {
        throw ValidationException(
          message: 'La nueva contraseña debe ser diferente a la actual',
        );
      }

      final requestBody = {
        'passwordActual': passwordActual,
        'passwordNueva': passwordNueva,
      };

      final response = await _apiClient.put(
        ApiEndpoints.cambiarPassword,
        data: requestBody,
      );

      AppLogger.d(
        '👤 ProfileService: Respuesta recibida: ${response.statusCode}',
      );

      final data = response.data as Map<String, dynamic>;

      if (data['success'] == true) {
        AppLogger.i('✅ ProfileService: Contraseña cambiada exitosamente');
        return;
      } else {
        throw ServerException(
          message: data['message'] ?? 'Error al cambiar contraseña',
        );
      }
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProfileService: Error inesperado cambiando contraseña',
        e,
        stackTrace,
      );
      throw ServerException(
        message: 'Error al cambiar la contraseña. Intenta nuevamente.',
      );
    }
  }

  /// ⚠️ Eliminar cuenta del usuario (BONUS)
  ///
  /// Requiere la contraseña del usuario para confirmar
  /// Esta acción es IRREVERSIBLE
  Future<void> eliminarCuenta({required String password}) async {
    try {
      AppLogger.i('👤 ProfileService: Eliminando cuenta (ACCIÓN CRÍTICA)');

      // Validación
      if (password.trim().isEmpty) {
        throw ValidationException(
          message: 'La contraseña es obligatoria para eliminar la cuenta',
        );
      }

      final requestBody = {'password': password};

      final response = await _apiClient.delete(
        ApiEndpoints.eliminarCuenta,
        data: requestBody,
      );

      AppLogger.d(
        '👤 ProfileService: Respuesta recibida: ${response.statusCode}',
      );

      final data = response.data as Map<String, dynamic>;

      if (data['success'] == true) {
        AppLogger.i('✅ ProfileService: Cuenta eliminada exitosamente');
        return;
      } else {
        throw ServerException(
          message: data['message'] ?? 'Error al eliminar cuenta',
        );
      }
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProfileService: Error inesperado eliminando cuenta',
        e,
        stackTrace,
      );
      throw ServerException(
        message: 'Error al eliminar la cuenta. Intenta nuevamente.',
      );
    }
  }

  // ============================================================================
  // MÉTODOS AUXILIARES
  // ============================================================================

  /// Validar formato de email
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }
}
