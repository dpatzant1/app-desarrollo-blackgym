import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/errors/exceptions.dart';
import '../../core/utils/logger.dart';
import '../models/entrenamiento.dart';
import '../models/estadisticas_entrenamientos.dart';

/// 🏋️ Servicio de Entrenamientos
///
/// Maneja todas las operaciones relacionadas con el historial de entrenamientos:
/// - Registro de sesiones de entrenamiento
/// - Historial con filtros (fecha, rutina, intensidad)
/// - Estadísticas por periodo
/// - Actualización de entrenamientos
/// - Eliminación de registros
class EntrenamientosService {
  // Singleton pattern
  static final EntrenamientosService _instance =
      EntrenamientosService._internal();
  factory EntrenamientosService() => _instance;
  EntrenamientosService._internal();

  // Dependencias
  final ApiClient _apiClient = ApiClient.instance();

  /// 📝 Registrar nuevo entrenamiento
  ///
  /// Registra una sesión de entrenamiento completada.
  ///
  /// **Parámetros:**
  /// - `rutinaId` (optional): ID de la rutina seguida
  /// - `duracionMinutos` (required): Duración en minutos (1-600)
  /// - `notas` (optional): Notas sobre el entrenamiento
  /// - `completado` (optional): Si fue completado (default: true)
  ///
  /// **Retorna:** [Entrenamiento] con el registro creado
  ///
  /// **Excepciones:**
  /// - [ValidationException] si los datos son inválidos
  /// - [NotFoundException] si la rutina no existe
  /// - [AppException] si hay error de conexión o servidor
  Future<Entrenamiento> registrarEntrenamiento({
    int? rutinaId,
    required int duracionMinutos,
    String? notas,
    bool completado = true,
  }) async {
    try {
      AppLogger.i(
        '🏋️ EntrenamientosService: Registrando entrenamiento - Duración: $duracionMinutos min',
      );

      // Validar datos antes de enviar
      if (duracionMinutos <= 0) {
        throw ValidationException(
          message: 'La duración debe ser mayor a 0 minutos',
        );
      }
      if (duracionMinutos > 600) {
        throw ValidationException(
          message: 'La duración no puede ser mayor a 600 minutos (10 horas)',
        );
      }

      // Preparar datos del request
      final Map<String, dynamic> data = {
        'duracion_minutos': duracionMinutos,
        'completado': completado,
      };

      if (rutinaId != null && rutinaId > 0) {
        data['rutina_id'] = rutinaId;
      }
      if (notas != null && notas.trim().isNotEmpty) {
        data['notas'] = notas.trim();
      }

      // Hacer request al backend
      final response = await _apiClient.post(
        ApiEndpoints.registrarEntrenamiento,
        data: data,
      );

      AppLogger.i(
        '✅ EntrenamientosService: Entrenamiento registrado exitosamente',
      );

      // Parsear respuesta
      final entrenamiento = Entrenamiento.fromJson(response.data['data']);
      return entrenamiento;
    } on ValidationException {
      rethrow;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ EntrenamientosService: Error al registrar entrenamiento',
        e,
        stackTrace,
      );
      throw AppException(
        message: 'Error al registrar el entrenamiento: ${e.toString()}',
      );
    }
  }

  /// 📊 Obtener historial de entrenamientos
  ///
  /// Obtiene el historial de entrenamientos con filtros opcionales.
  ///
  /// **Parámetros:**
  /// - `limite` (optional): Número máximo de registros (default: 30)
  /// - `fechaDesde` (optional): Filtrar desde esta fecha (formato: YYYY-MM-DD)
  /// - `fechaHasta` (optional): Filtrar hasta esta fecha (formato: YYYY-MM-DD)
  /// - `rutinaId` (optional): Filtrar por rutina específica
  ///
  /// **Retorna:** Lista de [Entrenamiento] ordenada por fecha descendente
  ///
  /// **Excepciones:**
  /// - [AppException] si hay error de conexión o servidor
  Future<List<Entrenamiento>> getHistorialEntrenamientos({
    int limite = 30,
    String? fechaDesde,
    String? fechaHasta,
    int? rutinaId,
  }) async {
    try {
      AppLogger.i(
        '🏋️ EntrenamientosService: Obteniendo historial (límite: $limite)',
      );

      // Preparar query parameters
      final Map<String, dynamic> queryParams = {'limite': limite};

      if (fechaDesde != null && fechaDesde.isNotEmpty) {
        queryParams['fechaDesde'] = fechaDesde;
      }
      if (fechaHasta != null && fechaHasta.isNotEmpty) {
        queryParams['fechaHasta'] = fechaHasta;
      }
      if (rutinaId != null && rutinaId > 0) {
        queryParams['rutinaId'] = rutinaId;
      }

      // Hacer request al backend
      final response = await _apiClient.get(
        ApiEndpoints.historialEntrenamientos,
        queryParameters: queryParams,
      );

      AppLogger.i('✅ EntrenamientosService: Historial obtenido exitosamente');

      // Parsear respuesta
      final List<dynamic> dataList = response.data['data'];
      final historial = dataList
          .map((json) => Entrenamiento.fromJson(json))
          .toList();

      AppLogger.d(
        '📊 EntrenamientosService: ${historial.length} entrenamientos obtenidos',
      );
      return historial;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ EntrenamientosService: Error al obtener historial',
        e,
        stackTrace,
      );
      throw AppException(
        message:
            'Error al obtener el historial de entrenamientos: ${e.toString()}',
      );
    }
  }

  /// 📈 Obtener estadísticas de entrenamientos
  ///
  /// Obtiene estadísticas calculadas para un periodo específico:
  /// - Total de entrenamientos y tiempo
  /// - Entrenamientos completados/incompletos
  /// - Días activos y racha actual
  /// - Rutinas más usadas
  /// - Frecuencia semanal
  ///
  /// **Parámetros:**
  /// - `periodo` (optional): 'semana', 'mes', 'año', 'total' (default: 'mes')
  ///
  /// **Retorna:** [EstadisticasEntrenamientos] con todas las estadísticas del periodo
  ///
  /// **Excepciones:**
  /// - [ValidationException] si el periodo es inválido
  /// - [AppException] si hay error de conexión o servidor
  Future<EstadisticasEntrenamientos> getEstadisticasEntrenamientos({
    String periodo = 'mes',
  }) async {
    try {
      AppLogger.i(
        '🏋️ EntrenamientosService: Obteniendo estadísticas (periodo: $periodo)',
      );

      // Validar periodo
      final periodosValidos = ['semana', 'mes', 'año', 'total'];
      if (!periodosValidos.contains(periodo.toLowerCase())) {
        throw ValidationException(
          message: 'Periodo inválido. Use: semana, mes, año o total',
        );
      }

      // Preparar query parameters
      final Map<String, dynamic> queryParams = {
        'periodo': periodo.toLowerCase(),
      };

      // Hacer request al backend
      final response = await _apiClient.get(
        ApiEndpoints.estadisticasEntrenamientos,
        queryParameters: queryParams,
      );

      AppLogger.i(
        '✅ EntrenamientosService: Estadísticas obtenidas exitosamente',
      );

      // Parsear respuesta
      final estadisticas = EstadisticasEntrenamientos.fromJson(
        response.data['data'],
      );
      return estadisticas;
    } on ValidationException {
      rethrow;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ EntrenamientosService: Error al obtener estadísticas',
        e,
        stackTrace,
      );
      throw AppException(
        message:
            'Error al obtener estadísticas de entrenamientos: ${e.toString()}',
      );
    }
  }

  /// ✏️ Actualizar entrenamiento existente
  ///
  /// Actualiza los datos de un entrenamiento registrado.
  /// Solo se pueden actualizar entrenamientos propios del usuario.
  ///
  /// **Parámetros:**
  /// - `id` (required): ID del entrenamiento a actualizar
  /// - `duracionMinutos` (optional): Nueva duración en minutos
  /// - `notas` (optional): Nuevas notas
  /// - `completado` (optional): Nuevo estado de completitud
  ///
  /// **Retorna:** [Entrenamiento] con los datos actualizados
  ///
  /// **Excepciones:**
  /// - [ValidationException] si los datos son inválidos
  /// - [NotFoundException] si el entrenamiento no existe
  /// - [AppException] si hay error de conexión o servidor
  Future<Entrenamiento> actualizarEntrenamiento({
    required int id,
    int? duracionMinutos,
    String? notas,
    bool? completado,
  }) async {
    try {
      AppLogger.i(
        '🏋️ EntrenamientosService: Actualizando entrenamiento ID: $id',
      );

      // Validar ID
      if (id <= 0) {
        throw ValidationException(message: 'ID de entrenamiento inválido');
      }

      // Validar duración si se proporciona
      if (duracionMinutos != null) {
        if (duracionMinutos <= 0 || duracionMinutos > 600) {
          throw ValidationException(
            message: 'La duración debe estar entre 1 y 600 minutos',
          );
        }
      }

      // Preparar datos del request (solo campos proporcionados)
      final Map<String, dynamic> data = {};

      if (duracionMinutos != null) {
        data['duracion_minutos'] = duracionMinutos;
      }
      if (notas != null) {
        data['notas'] = notas.trim();
      }
      if (completado != null) {
        data['completado'] = completado;
      }

      // Verificar que hay al menos un campo para actualizar
      if (data.isEmpty) {
        throw ValidationException(
          message: 'Debe proporcionar al menos un campo para actualizar',
        );
      }

      // Hacer request al backend
      final response = await _apiClient.put(
        ApiEndpoints.actualizarEntrenamiento(id),
        data: data,
      );

      AppLogger.i(
        '✅ EntrenamientosService: Entrenamiento actualizado exitosamente',
      );

      // Parsear respuesta
      final entrenamiento = Entrenamiento.fromJson(response.data['data']);
      return entrenamiento;
    } on ValidationException {
      rethrow;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ EntrenamientosService: Error al actualizar entrenamiento',
        e,
        stackTrace,
      );
      throw AppException(
        message: 'Error al actualizar el entrenamiento: ${e.toString()}',
      );
    }
  }

  /// 🗑️ Eliminar entrenamiento
  ///
  /// Elimina un entrenamiento por su ID.
  /// Solo se pueden eliminar entrenamientos propios del usuario autenticado.
  ///
  /// **Parámetros:**
  /// - `id` (required): ID del entrenamiento a eliminar
  ///
  /// **Retorna:** `true` si se eliminó correctamente
  ///
  /// **Excepciones:**
  /// - [ValidationException] si el ID es inválido
  /// - [NotFoundException] si el entrenamiento no existe
  /// - [AppException] si hay error de conexión o servidor
  Future<bool> eliminarEntrenamiento(int id) async {
    try {
      AppLogger.i(
        '🏋️ EntrenamientosService: Eliminando entrenamiento ID: $id',
      );

      // Validar ID
      if (id <= 0) {
        throw ValidationException(message: 'ID de entrenamiento inválido');
      }

      // Hacer request al backend
      await _apiClient.delete(ApiEndpoints.eliminarEntrenamiento(id));

      AppLogger.i(
        '✅ EntrenamientosService: Entrenamiento eliminado exitosamente',
      );
      return true;
    } on ValidationException {
      rethrow;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ EntrenamientosService: Error al eliminar entrenamiento',
        e,
        stackTrace,
      );
      throw AppException(
        message: 'Error al eliminar el entrenamiento: ${e.toString()}',
      );
    }
  }
}
