import 'package:json_annotation/json_annotation.dart';

part 'estadisticas_entrenamientos.g.dart';

/// 📊 Modelo de Estadísticas de Entrenamientos
///
/// Contiene estadísticas calculadas de los entrenamientos del usuario
/// para un periodo específico (semana, mes, año, total).
@JsonSerializable()
class EstadisticasEntrenamientos {
  /// Periodo de las estadísticas (semana, mes, año, total)
  final String periodo;

  /// Resumen general de los entrenamientos
  final ResumenEntrenamientos resumen;

  /// Rutinas más utilizadas en el periodo
  @JsonKey(name: 'rutinas_mas_usadas')
  final List<RutinaMasUsada> rutinasMasUsadas;

  /// Fechas relevantes
  final FechasEntrenamientos fechas;

  const EstadisticasEntrenamientos({
    required this.periodo,
    required this.resumen,
    required this.rutinasMasUsadas,
    required this.fechas,
  });

  /// Factory constructor para crear EstadisticasEntrenamientos desde JSON
  factory EstadisticasEntrenamientos.fromJson(Map<String, dynamic> json) =>
      _$EstadisticasEntrenamientosFromJson(json);

  /// Convierte las estadísticas a JSON
  Map<String, dynamic> toJson() => _$EstadisticasEntrenamientosToJson(this);

  @override
  String toString() {
    return 'EstadisticasEntrenamientos(periodo: $periodo, total: ${resumen.totalEntrenamientos})';
  }
}

/// 📋 Resumen de Entrenamientos
///
/// Resumen con métricas generales de los entrenamientos.
@JsonSerializable()
class ResumenEntrenamientos {
  /// Total de entrenamientos en el periodo
  @JsonKey(name: 'total_entrenamientos')
  final int totalEntrenamientos;

  /// Total de horas entrenadas (formateado)
  @JsonKey(name: 'total_horas')
  final String totalHoras;

  /// Total de minutos entrenados
  @JsonKey(name: 'total_minutos')
  final int totalMinutos;

  /// Duración promedio por entrenamiento (minutos)
  @JsonKey(name: 'duracion_promedio_minutos')
  final String duracionPromedioMinutos;

  /// Entrenamientos completados
  @JsonKey(name: 'entrenamientos_completados')
  final int entrenamientosCompletados;

  /// Entrenamientos incompletos/abandonados
  @JsonKey(name: 'entrenamientos_incompletos')
  final int entrenamientosIncompletos;

  /// Días activos (días únicos con al menos un entrenamiento)
  @JsonKey(name: 'dias_activos')
  final int diasActivos;

  /// Racha actual de días consecutivos entrenando
  @JsonKey(name: 'racha_actual_dias')
  final int rachaActualDias;

  /// Frecuencia semanal de entrenamientos
  @JsonKey(name: 'frecuencia_semanal')
  final String frecuenciaSemanal;

  const ResumenEntrenamientos({
    required this.totalEntrenamientos,
    required this.totalHoras,
    required this.totalMinutos,
    required this.duracionPromedioMinutos,
    required this.entrenamientosCompletados,
    required this.entrenamientosIncompletos,
    required this.diasActivos,
    required this.rachaActualDias,
    required this.frecuenciaSemanal,
  });

  factory ResumenEntrenamientos.fromJson(Map<String, dynamic> json) =>
      _$ResumenEntrenamientosFromJson(json);

  Map<String, dynamic> toJson() => _$ResumenEntrenamientosToJson(this);

  /// Porcentaje de completitud
  double get porcentajeCompletitud {
    if (totalEntrenamientos == 0) return 0;
    return (entrenamientosCompletados / totalEntrenamientos) * 100;
  }

  /// Verifica si tiene racha activa
  bool get tieneRacha => rachaActualDias > 0;

  @override
  String toString() {
    return 'ResumenEntrenamientos(total: $totalEntrenamientos, horas: $totalHoras, racha: $rachaActualDias días)';
  }
}

/// 🏋️ Rutina Más Usada
///
/// Información sobre una rutina frecuentemente utilizada.
@JsonSerializable()
class RutinaMasUsada {
  /// ID de la rutina
  final int id;

  /// Nombre de la rutina
  final String nombre;

  /// Veces que se realizó en el periodo
  @JsonKey(name: 'veces_realizada')
  final int vecesRealizada;

  /// Duración promedio cuando se usa esta rutina (minutos)
  @JsonKey(name: 'duracion_promedio')
  final String duracionPromedio;

  const RutinaMasUsada({
    required this.id,
    required this.nombre,
    required this.vecesRealizada,
    required this.duracionPromedio,
  });

  factory RutinaMasUsada.fromJson(Map<String, dynamic> json) =>
      _$RutinaMasUsadaFromJson(json);

  Map<String, dynamic> toJson() => _$RutinaMasUsadaToJson(this);

  @override
  String toString() {
    return 'RutinaMasUsada(nombre: $nombre, veces: $vecesRealizada, promedio: $duracionPromedio min)';
  }
}

/// 📅 Fechas de Entrenamientos
///
/// Fechas relevantes del historial de entrenamientos.
@JsonSerializable()
class FechasEntrenamientos {
  /// Fecha del primer entrenamiento registrado
  @JsonKey(name: 'primer_entrenamiento')
  final DateTime? primerEntrenamiento;

  /// Fecha del último entrenamiento registrado
  @JsonKey(name: 'ultimo_entrenamiento')
  final DateTime? ultimoEntrenamiento;

  const FechasEntrenamientos({
    this.primerEntrenamiento,
    this.ultimoEntrenamiento,
  });

  factory FechasEntrenamientos.fromJson(Map<String, dynamic> json) =>
      _$FechasEntrenamientosFromJson(json);

  Map<String, dynamic> toJson() => _$FechasEntrenamientosToJson(this);

  /// Calcula los días transcurridos desde el primer entrenamiento
  int? get diasDesdeInicio {
    if (primerEntrenamiento == null) return null;
    return DateTime.now().difference(primerEntrenamiento!).inDays;
  }

  /// Calcula los días desde el último entrenamiento
  int? get diasDesdeUltimo {
    if (ultimoEntrenamiento == null) return null;
    return DateTime.now().difference(ultimoEntrenamiento!).inDays;
  }

  @override
  String toString() {
    return 'FechasEntrenamientos(primer: $primerEntrenamiento, ultimo: $ultimoEntrenamiento)';
  }
}
