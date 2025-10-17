import 'package:flutter/foundation.dart';
import '../../../shared/models/progreso.dart';
import '../../../shared/models/estadisticas_progreso.dart';
import '../../../shared/services/progreso_service.dart';
import '../../../core/utils/logger.dart';
import '../../../core/errors/exceptions.dart';

/// 📈 Estado del Provider de Progreso
enum ProgressState {
  /// Estado inicial, sin datos cargados
  initial,

  /// Cargando datos
  loading,

  /// Datos cargados exitosamente
  loaded,

  /// Error al cargar datos
  error,

  /// Guardando nueva medición
  saving,

  /// Eliminando medición
  deleting,
}

/// 📈 Provider de Progreso Físico
///
/// Maneja el estado del módulo de progreso físico.
/// Proporciona métodos para:
/// - Cargar historial de mediciones
/// - Registrar nuevas mediciones
/// - Obtener estadísticas
/// - Eliminar mediciones
///
/// Estados posibles:
/// - initial: Sin datos cargados
/// - loading: Cargando datos del servidor
/// - loaded: Datos disponibles
/// - error: Error en la operación
/// - saving: Guardando nueva medición
/// - deleting: Eliminando medición
class ProgressProvider with ChangeNotifier {
  // Servicio de progreso
  final ProgresoService _progresoService = ProgresoService();

  // Estado actual
  ProgressState _state = ProgressState.initial;

  // Datos
  List<Progreso> _historial = [];
  EstadisticasProgreso? _estadisticas;
  Progreso? _ultimaMedicion;

  // Filtros aplicados
  int _limite = 30;
  String? _fechaDesde;
  String? _fechaHasta;

  // Mensaje de error
  String? _errorMessage;

  // ========== GETTERS ==========

  /// Estado actual del provider
  ProgressState get state => _state;

  /// Historial de mediciones
  List<Progreso> get historial => _historial;

  /// Estadísticas calculadas
  EstadisticasProgreso? get estadisticas => _estadisticas;

  /// Última medición registrada
  Progreso? get ultimaMedicion => _ultimaMedicion;

  /// Mensaje de error
  String? get errorMessage => _errorMessage;

  /// Límite de registros
  int get limite => _limite;

  /// Fecha desde (filtro)
  String? get fechaDesde => _fechaDesde;

  /// Fecha hasta (filtro)
  String? get fechaHasta => _fechaHasta;

  // Estados booleanos
  bool get isInitial => _state == ProgressState.initial;
  bool get isLoading => _state == ProgressState.loading;
  bool get isLoaded => _state == ProgressState.loaded;
  bool get hasError => _state == ProgressState.error;
  bool get isSaving => _state == ProgressState.saving;
  bool get isDeleting => _state == ProgressState.deleting;

  /// ¿Hay datos disponibles?
  bool get hasData => _historial.isNotEmpty;

  /// ¿Hay estadísticas disponibles?
  bool get hasEstadisticas => _estadisticas != null;

  /// ¿Hay filtros aplicados?
  bool get hasFilters => _fechaDesde != null || _fechaHasta != null;

  // ========== MÉTODOS PÚBLICOS ==========

  /// 📊 Cargar historial de mediciones
  ///
  /// Carga el historial de progreso con los filtros actuales.
  /// Si es la primera carga, también carga estadísticas.
  Future<void> cargarHistorial({bool forzarRecarga = false}) async {
    try {
      // Si ya hay datos y no es recarga forzada, no hacer nada
      if (_historial.isNotEmpty && !forzarRecarga) {
        AppLogger.d('📈 ProgressProvider: Datos ya cargados, omitiendo...');
        return;
      }

      AppLogger.i('📈 ProgressProvider: Cargando historial de progreso...');
      _setState(ProgressState.loading);
      _errorMessage = null;

      // Cargar historial del servicio
      _historial = await _progresoService.getHistorialProgreso(
        limite: _limite,
        fechaDesde: _fechaDesde,
        fechaHasta: _fechaHasta,
      );

      // Si hay datos, obtener la última medición
      if (_historial.isNotEmpty) {
        _ultimaMedicion = _historial.first;
      }

      // Si es la primera carga, también cargar estadísticas
      if (_estadisticas == null || forzarRecarga) {
        await _cargarEstadisticas();
      }

      _setState(ProgressState.loaded);
      AppLogger.i(
        '✅ ProgressProvider: ${_historial.length} mediciones cargadas',
      );
    } on AppException catch (e) {
      AppLogger.e('❌ ProgressProvider: Error cargando historial', e);
      _errorMessage = e.message;
      _setState(ProgressState.error);

      // Volver a loaded si hay datos previos, sino a initial
      Future.delayed(const Duration(seconds: 3), () {
        if (_state == ProgressState.error) {
          _setState(
            _historial.isNotEmpty
                ? ProgressState.loaded
                : ProgressState.initial,
          );
        }
      });
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProgressProvider: Error inesperado cargando historial',
        e,
        stackTrace,
      );
      _errorMessage = 'Error al cargar el historial: ${e.toString()}';
      _setState(ProgressState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == ProgressState.error) {
          _setState(
            _historial.isNotEmpty
                ? ProgressState.loaded
                : ProgressState.initial,
          );
        }
      });
    }
  }

  /// 📝 Registrar nueva medición de progreso
  ///
  /// Registra una nueva medición y actualiza el historial.
  ///
  /// Retorna true si se registró exitosamente, false en caso contrario.
  Future<bool> registrarProgreso({required double peso, String? notas}) async {
    try {
      AppLogger.i('📈 ProgressProvider: Registrando nueva medición...');
      _setState(ProgressState.saving);
      _errorMessage = null;

      // Registrar en el servicio
      final nuevaMedicion = await _progresoService.registrarProgreso(
        peso: peso,
        notas: notas,
      );

      // Agregar al inicio del historial
      _historial.insert(0, nuevaMedicion);
      _ultimaMedicion = nuevaMedicion;

      // Si el historial supera el límite, remover el último
      if (_historial.length > _limite) {
        _historial.removeLast();
      }

      // Recargar estadísticas en segundo plano
      _cargarEstadisticas();

      _setState(ProgressState.loaded);
      AppLogger.i('✅ ProgressProvider: Medición registrada exitosamente');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ ProgressProvider: Error registrando medición', e);
      _errorMessage = e.message;
      _setState(ProgressState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == ProgressState.error) {
          _setState(
            _historial.isNotEmpty
                ? ProgressState.loaded
                : ProgressState.initial,
          );
        }
      });

      return false;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProgressProvider: Error inesperado registrando medición',
        e,
        stackTrace,
      );
      _errorMessage = 'Error al registrar la medición: ${e.toString()}';
      _setState(ProgressState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == ProgressState.error) {
          _setState(
            _historial.isNotEmpty
                ? ProgressState.loaded
                : ProgressState.initial,
          );
        }
      });

      return false;
    }
  }

  /// 🗑️ Eliminar medición de progreso
  ///
  /// Elimina una medición por su ID y actualiza el historial.
  ///
  /// Retorna true si se eliminó exitosamente, false en caso contrario.
  Future<bool> eliminarProgreso(int id) async {
    try {
      AppLogger.i('📈 ProgressProvider: Eliminando medición ID: $id');
      _setState(ProgressState.deleting);
      _errorMessage = null;

      // Eliminar en el servicio
      await _progresoService.eliminarProgreso(id);

      // Remover del historial local
      _historial.removeWhere((p) => p.id == id);

      // Actualizar última medición
      if (_historial.isNotEmpty) {
        _ultimaMedicion = _historial.first;
      } else {
        _ultimaMedicion = null;
      }

      // Recargar estadísticas en segundo plano
      _cargarEstadisticas();

      _setState(ProgressState.loaded);
      AppLogger.i('✅ ProgressProvider: Medición eliminada exitosamente');
      return true;
    } on AppException catch (e) {
      AppLogger.e('❌ ProgressProvider: Error eliminando medición', e);
      _errorMessage = e.message;
      _setState(ProgressState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == ProgressState.error) {
          _setState(
            _historial.isNotEmpty
                ? ProgressState.loaded
                : ProgressState.initial,
          );
        }
      });

      return false;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProgressProvider: Error inesperado eliminando medición',
        e,
        stackTrace,
      );
      _errorMessage = 'Error al eliminar la medición: ${e.toString()}';
      _setState(ProgressState.error);

      Future.delayed(const Duration(seconds: 3), () {
        if (_state == ProgressState.error) {
          _setState(
            _historial.isNotEmpty
                ? ProgressState.loaded
                : ProgressState.initial,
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
  }) async {
    AppLogger.i('📈 ProgressProvider: Actualizando filtros...');

    _limite = limite ?? _limite;
    _fechaDesde = fechaDesde;
    _fechaHasta = fechaHasta;

    // Recargar con nuevos filtros
    await cargarHistorial(forzarRecarga: true);
  }

  /// 🧹 Limpiar filtros
  ///
  /// Limpia todos los filtros y recarga el historial.
  Future<void> limpiarFiltros() async {
    AppLogger.i('📈 ProgressProvider: Limpiando filtros...');

    _limite = 30;
    _fechaDesde = null;
    _fechaHasta = null;

    await cargarHistorial(forzarRecarga: true);
  }

  /// 🧹 Limpiar error
  ///
  /// Limpia el mensaje de error y vuelve al estado anterior.
  void clearError() {
    if (_state == ProgressState.error) {
      _errorMessage = null;
      _setState(
        _historial.isNotEmpty ? ProgressState.loaded : ProgressState.initial,
      );
      AppLogger.d('🧹 ProgressProvider: Error limpiado');
    }
  }

  /// 🔄 Refrescar todo
  ///
  /// Recarga historial y estadísticas forzadamente.
  Future<void> refresh() async {
    AppLogger.i('📈 ProgressProvider: Refrescando datos...');
    await cargarHistorial(forzarRecarga: true);
  }

  // ========== MÉTODOS PRIVADOS ==========

  /// Cargar estadísticas de progreso
  Future<void> _cargarEstadisticas() async {
    try {
      AppLogger.d('📈 ProgressProvider: Cargando estadísticas...');
      _estadisticas = await _progresoService.getEstadisticasProgreso();
      AppLogger.d('✅ ProgressProvider: Estadísticas cargadas');
      notifyListeners();
    } on NotFoundException catch (e) {
      AppLogger.w(
        '⚠️ ProgressProvider: No hay suficientes datos para estadísticas',
        e,
      );
      _estadisticas = null;
    } catch (e, stackTrace) {
      AppLogger.e(
        '❌ ProgressProvider: Error cargando estadísticas',
        e,
        stackTrace,
      );
      _estadisticas = null;
    }
  }

  /// Cambiar estado y notificar listeners
  void _setState(ProgressState newState) {
    _state = newState;
    notifyListeners();
    AppLogger.d('🔄 ProgressProvider: Estado cambiado a: $newState');
  }

  /// Override toString para debugging
  @override
  String toString() {
    return 'ProgressProvider('
        'state: $_state, '
        'registros: ${_historial.length}, '
        'hasEstadisticas: $hasEstadisticas, '
        'hasError: $hasError'
        ')';
  }
}
