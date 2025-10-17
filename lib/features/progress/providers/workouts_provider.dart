import 'package:flutter/foundation.dart';
import '../../../shared/models/entrenamiento.dart';
import '../../../shared/models/estadisticas_entrenamientos.dart';
import '../../../shared/services/entrenamientos_service.dart';
import '../../../core/utils/logger.dart';
import '../../../core/errors/exceptions.dart';

/// 🏋️ Estado del Provider de Entrenamientos
enum WorkoutsState {
  /// Estado inicial, sin datos cargados
  initial,

  /// Cargando datos
  loading,

  /// Datos cargados exitosamente
  loaded,

  /// Error al cargar datos
  error,

  /// Guardando nuevo entrenamiento
  saving,

  /// Actualizando entrenamiento
  updating,

  /// Eliminando entrenamiento
  deleting,
}

/// 🏋️ Provider de Entrenamientos
///
/// Maneja el estado del módulo de historial de entrenamientos.
/// Proporciona métodos para:
/// - Cargar historial de entrenamientos
/// - Registrar nuevas sesiones
/// - Actualizar entrenamientos existentes
/// - Obtener estadísticas por periodo
/// - Eliminar entrenamientos
///
/// Estados posibles:
/// - initial: Sin datos cargados
/// - loading: Cargando datos del servidor
/// - loaded: Datos disponibles
/// - error: Error en la operación
/// - saving: Guardando nuevo entrenamiento
/// - updating: Actualizando entrenamiento
/// - deleting: Eliminando entrenamiento
class WorkoutsProvider with ChangeNotifier {
  // Servicio de entrenamientos
  final EntrenamientosService _entrenamientosService = EntrenamientosService();

  // Estado actual
  WorkoutsState _state = WorkoutsState.initial;

  // Datos
  List<Entrenamiento> _historial = [];
  EstadisticasEntrenamientos? _estadisticas;

  // Filtros aplicados
  int _limite = 30;
  String? _fechaDesde;
  String? _fechaHasta;
  int? _rutinaId;
  String _periodoEstadisticas = 'mes';

  // Mensaje de error
  String? _errorMessage;

  // ========== GETTERS ==========

  /// Estado actual del provider
  WorkoutsState get state => _state;

  /// Historial de entrenamientos
  List<Entrenamiento> get historial => _historial;

  /// Estadísticas calculadas
  EstadisticasEntrenamientos? get estadisticas => _estadisticas;

  /// Mensaje de error
  String? get errorMessage => _errorMessage;

  /// Límite de registros
  int get limite => _limite;

  /// Fecha desde (filtro)
  String? get fechaDesde => _fechaDesde;

  /// Fecha hasta (filtro)
  String? get fechaHasta => _fechaHasta;

  /// ID de rutina (filtro)
  int? get rutinaId => _rutinaId;

  /// Periodo de estadísticas actual
  String get periodoEstadisticas => _periodoEstadisticas;

  // Estados booleanos
  bool get isInitial => _state == WorkoutsState.initial;
  bool get isLoading => _state == WorkoutsState.loading;
  bool get isLoaded => _state == WorkoutsState.loaded;
  bool get hasError => _state == WorkoutsState.error;
  bool get isSaving => _state == WorkoutsState.saving;
  bool get isUpdating => _state == WorkoutsState.updating;
  bool get isDeleting => _state == WorkoutsState.deleting;

  /// ¿Hay datos disponibles?
  bool get hasData => _historial.isNotEmpty;

  /// ¿Hay estadísticas disponibles?
  bool get hasEstadisticas => _estadisticas != null;

  /// ¿Hay filtros aplicados?
  bool get hasFilters =>
      _fechaDesde != null || _fechaHasta != null || _rutinaId != null;

  /// Total de entrenamientos completados en el historial
  int get totalCompletados => _historial.where((e) => e.completado).length;

  /// Total de entrenamientos incompletos en el historial
  int get totalIncompletos => _historial.where((e) => !e.completado).length;

  /// Duración total en minutos de entrenamientos en el historial
  int get duracionTotal =>
      _historial.fold(0, (sum, e) => sum + e.duracionMinutos);

  // ========== MÉTODOS PÚBLICOS ==========

  /// 📊 Cargar historial de entrenamientos
  ///
  /// Carga el historial con los filtros actuales.
  /// Si es la primera carga, también carga estadísticas.
  Future<void> cargarHistorial({bool forzarRecarga = false}) async {
    try {
      // Si ya hay datos y no es recarga forzada, no hacer nada
      if (_historial.isNotEmpty && !forzarRecarga) {
        AppLogger.d('🏋️ WorkoutsProvider: Datos ya cargados, omitiendo...');
        return;
      }

      AppLogger.i(
        '🏋️ WorkoutsProvider: Cargando historial de entrenamientos...',
      );
      _setState(WorkoutsState.loading);
      _errorMessage = null;

      // Cargar historial del servicio
      _historial = await _entrenamientosService.getHistorialEntrenamientos(
        limite: _limite,
        fechaDesde: _fechaDesde,
        fechaHasta: _fechaHasta,
        rutinaId: _rutinaId,
      );

      // Si es la primera carga, también cargar estadísticas
      if (_estadisticas == null || forzarRecarga) {
        await _cargarEstadisticas();
      }

      _setState(WorkoutsState.loaded);
      AppLogger.i(
        '✅ WorkoutsProvider: ${_historial.length} entrenamientos cargados',
      );
    } on AppException catch (e) {
      AppLogger.e('❌ WorkoutsProvider: Error cargando historial', e);
      _errorMessage = e.message;
      _setState(WorkoutsState.error);

      // Volver a loaded si hay datos previos, sino a initial
      Future.delayed(const Duration(seconds: 3), () {
        if (_state == WorkoutsState.error) {
          _setState(
            _historial.isNotEmpty
                ? WorkoutsState.loaded
                : WorkoutsState.initial,
          );
        }
      });
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ WorkoutsProvider: Error inesperado cargando historial',
        e,
        stackTrace,
      );
      _errorMessage = 'Error al cargar el historial: ${e.toString()}';
      _setState(WorkoutsState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == WorkoutsState.error) {
          _setState(
            _historial.isNotEmpty
                ? WorkoutsState.loaded
                : WorkoutsState.initial,
          );
        }
      });
    }
  }

  /// 📝 Registrar nuevo entrenamiento
  ///
  /// Registra una nueva sesión de entrenamiento y actualiza el historial.
  ///
  /// Retorna true si se registró exitosamente, false en caso contrario.
  Future<bool> registrarEntrenamiento({
    int? rutinaId,
    required int duracionMinutos,
    String? notas,
    bool completado = true,
  }) async {
    try {
      AppLogger.i('🏋️ WorkoutsProvider: Registrando nuevo entrenamiento...');
      _setState(WorkoutsState.saving);
      _errorMessage = null;

      // Registrar en el servicio
      final nuevoEntrenamiento = await _entrenamientosService
          .registrarEntrenamiento(
            rutinaId: rutinaId,
            duracionMinutos: duracionMinutos,
            notas: notas,
            completado: completado,
          );

      // Agregar al inicio del historial
      _historial.insert(0, nuevoEntrenamiento);

      // Si el historial supera el límite, remover el último
      if (_historial.length > _limite) {
        _historial.removeLast();
      }

      // Recargar estadísticas en segundo plano
      _cargarEstadisticas();

      _setState(WorkoutsState.loaded);
      AppLogger.i('✅ WorkoutsProvider: Entrenamiento registrado exitosamente');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ WorkoutsProvider: Error registrando entrenamiento', e);
      _errorMessage = e.message;
      _setState(WorkoutsState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == WorkoutsState.error) {
          _setState(
            _historial.isNotEmpty
                ? WorkoutsState.loaded
                : WorkoutsState.initial,
          );
        }
      });

      return false;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ WorkoutsProvider: Error inesperado registrando entrenamiento',
        e,
        stackTrace,
      );
      _errorMessage = 'Error al registrar el entrenamiento: ${e.toString()}';
      _setState(WorkoutsState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == WorkoutsState.error) {
          _setState(
            _historial.isNotEmpty
                ? WorkoutsState.loaded
                : WorkoutsState.initial,
          );
        }
      });

      return false;
    }
  }

  /// ✏️ Actualizar entrenamiento existente
  ///
  /// Actualiza los datos de un entrenamiento y refresca el historial.
  ///
  /// Retorna true si se actualizó exitosamente, false en caso contrario.
  Future<bool> actualizarEntrenamiento({
    required int id,
    int? duracionMinutos,
    String? notas,
    bool? completado,
  }) async {
    try {
      AppLogger.i('🏋️ WorkoutsProvider: Actualizando entrenamiento ID: $id');
      _setState(WorkoutsState.updating);
      _errorMessage = null;

      // Actualizar en el servicio
      final entrenamientoActualizado = await _entrenamientosService
          .actualizarEntrenamiento(
            id: id,
            duracionMinutos: duracionMinutos,
            notas: notas,
            completado: completado,
          );

      // Actualizar en el historial local
      final index = _historial.indexWhere((e) => e.id == id);
      if (index != -1) {
        _historial[index] = entrenamientoActualizado;
      }

      // Recargar estadísticas en segundo plano
      _cargarEstadisticas();

      _setState(WorkoutsState.loaded);
      AppLogger.i('✅ WorkoutsProvider: Entrenamiento actualizado exitosamente');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ WorkoutsProvider: Error actualizando entrenamiento', e);
      _errorMessage = e.message;
      _setState(WorkoutsState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == WorkoutsState.error) {
          _setState(
            _historial.isNotEmpty
                ? WorkoutsState.loaded
                : WorkoutsState.initial,
          );
        }
      });

      return false;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ WorkoutsProvider: Error inesperado actualizando entrenamiento',
        e,
        stackTrace,
      );
      _errorMessage = 'Error al actualizar el entrenamiento: ${e.toString()}';
      _setState(WorkoutsState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == WorkoutsState.error) {
          _setState(
            _historial.isNotEmpty
                ? WorkoutsState.loaded
                : WorkoutsState.initial,
          );
        }
      });

      return false;
    }
  }

  /// 🗑️ Eliminar entrenamiento
  ///
  /// Elimina un entrenamiento por su ID y actualiza el historial.
  ///
  /// Retorna true si se eliminó exitosamente, false en caso contrario.
  Future<bool> eliminarEntrenamiento(int id) async {
    try {
      AppLogger.i('🏋️ WorkoutsProvider: Eliminando entrenamiento ID: $id');
      _setState(WorkoutsState.deleting);
      _errorMessage = null;

      // Eliminar en el servicio
      await _entrenamientosService.eliminarEntrenamiento(id);

      // Remover del historial local
      _historial.removeWhere((e) => e.id == id);

      // Recargar estadísticas en segundo plano
      _cargarEstadisticas();

      _setState(WorkoutsState.loaded);
      AppLogger.i('✅ WorkoutsProvider: Entrenamiento eliminado exitosamente');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ WorkoutsProvider: Error eliminando entrenamiento', e);
      _errorMessage = e.message;
      _setState(WorkoutsState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == WorkoutsState.error) {
          _setState(
            _historial.isNotEmpty
                ? WorkoutsState.loaded
                : WorkoutsState.initial,
          );
        }
      });

      return false;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ WorkoutsProvider: Error inesperado eliminando entrenamiento',
        e,
        stackTrace,
      );
      _errorMessage = 'Error al eliminar el entrenamiento: ${e.toString()}';
      _setState(WorkoutsState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == WorkoutsState.error) {
          _setState(
            _historial.isNotEmpty
                ? WorkoutsState.loaded
                : WorkoutsState.initial,
          );
        }
      });

      return false;
    }
  }

  /// 🔄 Actualizar filtros de búsqueda
  ///
  /// Actualiza los filtros y recarga el historial automáticamente.
  Future<void> actualizarFiltros({
    int? limite,
    String? fechaDesde,
    String? fechaHasta,
    int? rutinaId,
  }) async {
    AppLogger.i('🏋️ WorkoutsProvider: Actualizando filtros...');

    _limite = limite ?? _limite;
    _fechaDesde = fechaDesde;
    _fechaHasta = fechaHasta;
    _rutinaId = rutinaId;

    // Recargar con nuevos filtros
    await cargarHistorial(forzarRecarga: true);
  }

  /// 📈 Cambiar periodo de estadísticas
  ///
  /// Cambia el periodo de las estadísticas y las recarga.
  /// Periodos válidos: 'semana', 'mes', 'año', 'total'
  Future<void> cambiarPeriodoEstadisticas(String periodo) async {
    if (_periodoEstadisticas == periodo) {
      AppLogger.d(
        '🏋️ WorkoutsProvider: Periodo ya seleccionado, omitiendo...',
      );
      return;
    }

    AppLogger.i('🏋️ WorkoutsProvider: Cambiando periodo a: $periodo');
    _periodoEstadisticas = periodo;

    await _cargarEstadisticas();
  }

  /// 🧹 Limpiar filtros
  ///
  /// Limpia todos los filtros y recarga el historial.
  Future<void> limpiarFiltros() async {
    AppLogger.i('🏋️ WorkoutsProvider: Limpiando filtros...');

    _limite = 30;
    _fechaDesde = null;
    _fechaHasta = null;
    _rutinaId = null;

    await cargarHistorial(forzarRecarga: true);
  }

  /// 🧹 Limpiar error
  ///
  /// Limpia el mensaje de error y vuelve al estado anterior.
  void clearError() {
    if (_state == WorkoutsState.error) {
      _errorMessage = null;
      _setState(
        _historial.isNotEmpty ? WorkoutsState.loaded : WorkoutsState.initial,
      );
      AppLogger.d('🧹 WorkoutsProvider: Error limpiado');
    }
  }

  /// 🔄 Refrescar todo
  ///
  /// Recarga historial y estadísticas forzadamente.
  Future<void> refresh() async {
    AppLogger.i('🏋️ WorkoutsProvider: Refrescando datos...');
    await cargarHistorial(forzarRecarga: true);
  }

  // ========== MÉTODOS PRIVADOS ==========

  /// Cargar estadísticas de entrenamientos
  Future<void> _cargarEstadisticas() async {
    try {
      AppLogger.d(
        '🏋️ WorkoutsProvider: Cargando estadísticas (periodo: $_periodoEstadisticas)...',
      );
      _estadisticas = await _entrenamientosService
          .getEstadisticasEntrenamientos(periodo: _periodoEstadisticas);
      AppLogger.d('✅ WorkoutsProvider: Estadísticas cargadas');
      notifyListeners();
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ WorkoutsProvider: Error cargando estadísticas',
        e,
        stackTrace,
      );
      _estadisticas = null;
    }
  }

  /// Cambiar estado y notificar listeners
  void _setState(WorkoutsState newState) {
    _state = newState;
    notifyListeners();
    AppLogger.d('🔄 WorkoutsProvider: Estado cambiado a: $newState');
  }

  /// Override toString para debugging
  @override
  String toString() {
    return 'WorkoutsProvider('
        'state: $_state, '
        'entrenamientos: ${_historial.length}, '
        'completados: $totalCompletados, '
        'periodo: $_periodoEstadisticas, '
        'hasEstadisticas: $hasEstadisticas, '
        'hasError: $hasError'
        ')';
  }
}
