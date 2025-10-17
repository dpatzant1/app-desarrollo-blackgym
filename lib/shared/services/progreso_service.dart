import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/errors/exceptions.dart';
import '../../core/utils/logger.dart';
import '../models/progreso.dart';
import '../models/estadisticas_progreso.dart';

/// 📈 Servicio de Progreso Físico
///
/// Maneja todas las operaciones relacionadas con el tracking de progreso:
/// - Registro de mediciones de peso y medidas corporales
/// - Historial de progreso con filtros
/// - Estadísticas y comparaciones
/// - Última medición registrada
/// - Eliminación de registros
class ProgresoService {
  // Singleton pattern
  static final ProgresoService _instance = ProgresoService._internal();
  factory ProgresoService() => _instance;
  ProgresoService._internal();

  // Dependencias
  final ApiClient _apiClient = ApiClient.instance();

  /// 📝 Registrar nueva medición de progreso
  ///
  /// Registra una medición de peso y opcionalmente otras medidas corporales.
  ///
  /// **Parámetros:**
  /// - `peso` (required): Peso en kilogramos (20-300 kg)
  /// - `notas` (optional): Notas adicionales sobre la medición
  ///
  /// **Retorna:** [Progreso] con la medición registrada
  ///
  /// **Excepciones:**
  /// - [ValidationException] si el peso es inválido
  /// - [AppException] si hay error de conexión o servidor
  Future<Progreso> registrarProgreso({
    required double peso,
    String? notas,
  }) async {
    try {
      AppLogger.i(
        '📈 ProgresoService: Registrando nueva medición - Peso: $peso kg',
      );

      // Validar datos antes de enviar
      if (peso <= 0) {
        throw ValidationException(message: 'El peso debe ser mayor a 0');
      }
      if (peso < 20 || peso > 300) {
        throw ValidationException(
          message: 'El peso debe estar entre 20 y 300 kg',
        );
      }

      // Preparar datos del request
      final Map<String, dynamic> data = {'peso': peso};

      if (notas != null && notas.trim().isNotEmpty) {
        data['notas'] = notas.trim();
      }

      // Hacer request al backend
      final response = await _apiClient.post(
        ApiEndpoints.registrarProgreso,
        data: data,
      );

      AppLogger.i('✅ ProgresoService: Medición registrada exitosamente');

      // Parsear respuesta
      final progreso = Progreso.fromJson(response.data['data']);
      return progreso;
    } on ValidationException {
      rethrow;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProgresoService: Error al registrar progreso',
        e,
        stackTrace,
      );
      throw AppException(
        message: 'Error al registrar el progreso: ${e.toString()}',
      );
    }
  }

  /// 📊 Obtener historial de progreso
  ///
  /// Obtiene el historial de mediciones con filtros opcionales.
  ///
  /// **Parámetros:**
  /// - `limite` (optional): Número máximo de registros (default: 30)
  /// - `fechaDesde` (optional): Filtrar desde esta fecha (formato: YYYY-MM-DD)
  /// - `fechaHasta` (optional): Filtrar hasta esta fecha (formato: YYYY-MM-DD)
  ///
  /// **Retorna:** Lista de [Progreso] ordenada por fecha descendente
  ///
  /// **Excepciones:**
  /// - [AppException] si hay error de conexión o servidor
  Future<List<Progreso>> getHistorialProgreso({
    int limite = 30,
    String? fechaDesde,
    String? fechaHasta,
  }) async {
    try {
      AppLogger.i('📈 ProgresoService: Obteniendo historial (límite: $limite)');

      // Preparar query parameters
      final Map<String, dynamic> queryParams = {'limite': limite};

      if (fechaDesde != null && fechaDesde.isNotEmpty) {
        queryParams['fechaDesde'] = fechaDesde;
      }
      if (fechaHasta != null && fechaHasta.isNotEmpty) {
        queryParams['fechaHasta'] = fechaHasta;
      }

      // Hacer request al backend
      final response = await _apiClient.get(
        ApiEndpoints.historialProgreso,
        queryParameters: queryParams,
      );

      AppLogger.i('✅ ProgresoService: Historial obtenido exitosamente');

      // Parsear respuesta
      final List<dynamic> dataList = response.data['data'];
      final historial = dataList
          .map((json) => Progreso.fromJson(json))
          .toList();

      AppLogger.d(
        '📊 ProgresoService: ${historial.length} registros obtenidos',
      );
      return historial;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProgresoService: Error al obtener historial',
        e,
        stackTrace,
      );
      throw AppException(
        message: 'Error al obtener el historial de progreso: ${e.toString()}',
      );
    }
  }

  /// 📈 Obtener estadísticas de progreso
  ///
  /// Obtiene estadísticas calculadas del progreso del usuario:
  /// - Comparación entre primera y última medición
  /// - Promedios, mínimos y máximos
  /// - Días de seguimiento
  ///
  /// **Retorna:** [EstadisticasProgreso] con todas las estadísticas
  ///
  /// **Excepciones:**
  /// - [NotFoundException] si no hay suficientes datos
  /// - [AppException] si hay error de conexión o servidor
  Future<EstadisticasProgreso> getEstadisticasProgreso() async {
    try {
      AppLogger.i('📈 ProgresoService: Obteniendo estadísticas de progreso');

      // Hacer request al backend
      final response = await _apiClient.get(ApiEndpoints.estadisticasProgreso);

      AppLogger.i('✅ ProgresoService: Estadísticas obtenidas exitosamente');

      // Parsear respuesta
      final estadisticas = EstadisticasProgreso.fromJson(response.data['data']);
      return estadisticas;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProgresoService: Error al obtener estadísticas',
        e,
        stackTrace,
      );
      throw AppException(
        message: 'Error al obtener estadísticas de progreso: ${e.toString()}',
      );
    }
  }

  /// 🔍 Obtener última medición de progreso
  ///
  /// Obtiene la medición más reciente del usuario.
  ///
  /// **Retorna:** [Progreso] con la última medición
  ///
  /// **Excepciones:**
  /// - [NotFoundException] si no hay registros
  /// - [AppException] si hay error de conexión o servidor
  Future<Progreso> getUltimoProgreso() async {
    try {
      AppLogger.i('📈 ProgresoService: Obteniendo última medición');

      // Hacer request al backend
      final response = await _apiClient.get(ApiEndpoints.ultimoProgreso);

      AppLogger.i('✅ ProgresoService: Última medición obtenida');

      // Parsear respuesta
      final progreso = Progreso.fromJson(response.data['data']);
      return progreso;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProgresoService: Error al obtener última medición',
        e,
        stackTrace,
      );
      throw AppException(
        message: 'Error al obtener la última medición: ${e.toString()}',
      );
    }
  }

  /// 🗑️ Eliminar registro de progreso
  ///
  /// Elimina una medición de progreso por su ID.
  /// Solo se pueden eliminar registros propios del usuario autenticado.
  ///
  /// **Parámetros:**
  /// - `id` (required): ID del registro a eliminar
  ///
  /// **Retorna:** `true` si se eliminó correctamente
  ///
  /// **Excepciones:**
  /// - [ValidationException] si el ID es inválido
  /// - [NotFoundException] si el registro no existe
  /// - [AppException] si hay error de conexión o servidor
  Future<bool> eliminarProgreso(int id) async {
    try {
      AppLogger.i('📈 ProgresoService: Eliminando registro ID: $id');

      // Validar ID
      if (id <= 0) {
        throw ValidationException(message: 'ID de registro inválido');
      }

      // Hacer request al backend
      await _apiClient.delete(ApiEndpoints.eliminarProgreso(id));

      AppLogger.i('✅ ProgresoService: Registro eliminado exitosamente');
      return true;
    } on ValidationException {
      rethrow;
    } on AppException {
      rethrow;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProgresoService: Error al eliminar registro',
        e,
        stackTrace,
      );
      throw AppException(
        message: 'Error al eliminar el registro: ${e.toString()}',
      );
    }
  }
}
