import 'package:json_annotation/json_annotation.dart';

part 'estadisticas_progreso.g.dart';

/// 📊 Modelo de Estadísticas de Progreso
///
/// Contiene estadísticas calculadas del progreso físico del usuario.
/// Incluye comparación entre medición inicial y actual, y métricas generales.
@JsonSerializable()
class EstadisticasProgreso {
  /// Comparación entre primera y última medición
  final ComparacionProgreso comparacion;

  /// Estadísticas generales calculadas
  final EstadisticasGeneralesProgreso estadisticas;

  const EstadisticasProgreso({
    required this.comparacion,
    required this.estadisticas,
  });

  /// Factory constructor para crear EstadisticasProgreso desde JSON
  factory EstadisticasProgreso.fromJson(Map<String, dynamic> json) =>
      _$EstadisticasProgresoFromJson(json);

  /// Convierte las estadísticas a JSON
  Map<String, dynamic> toJson() => _$EstadisticasProgresoToJson(this);

  @override
  String toString() {
    return 'EstadisticasProgreso(comparacion: $comparacion, estadisticas: $estadisticas)';
  }
}

/// 🔄 Comparación de Progreso
///
/// Compara las mediciones inicial y actual del usuario.
@JsonSerializable()
class ComparacionProgreso {
  /// Datos de la medición inicial
  final MedicionProgreso inicial;

  /// Datos de la medición actual (más reciente)
  final MedicionProgreso actual;

  /// Diferencias calculadas entre inicial y actual
  final DiferenciasProgreso diferencias;

  const ComparacionProgreso({
    required this.inicial,
    required this.actual,
    required this.diferencias,
  });

  factory ComparacionProgreso.fromJson(Map<String, dynamic> json) =>
      _$ComparacionProgresoFromJson(json);

  Map<String, dynamic> toJson() => _$ComparacionProgresoToJson(this);

  @override
  String toString() {
    return 'ComparacionProgreso(inicial: $inicial, actual: $actual, diferencias: $diferencias)';
  }
}

/// 📏 Medición de Progreso
///
/// Representa una medición (inicial o actual) en la comparación.
@JsonSerializable()
class MedicionProgreso {
  /// Peso en kilogramos
  final double peso;

  /// Fecha de la medición
  final DateTime fecha;

  const MedicionProgreso({required this.peso, required this.fecha});

  factory MedicionProgreso.fromJson(Map<String, dynamic> json) =>
      _$MedicionProgresoFromJson(json);

  Map<String, dynamic> toJson() => _$MedicionProgresoToJson(this);

  @override
  String toString() => 'MedicionProgreso(peso: $peso kg, fecha: $fecha)';
}

/// ➖ Diferencias de Progreso
///
/// Diferencias calculadas entre medición inicial y actual.
@JsonSerializable()
class DiferenciasProgreso {
  /// Diferencia de peso (puede ser negativa si bajó de peso)
  final double peso;

  const DiferenciasProgreso({required this.peso});

  factory DiferenciasProgreso.fromJson(Map<String, dynamic> json) =>
      _$DiferenciasProgresoFromJson(json);

  Map<String, dynamic> toJson() => _$DiferenciasProgresoToJson(this);

  /// Verifica si aumentó de peso
  bool get aumento => peso > 0;

  /// Verifica si bajó de peso
  bool get disminuyo => peso < 0;

  /// Verifica si se mantuvo igual
  bool get mantuvo => peso == 0;

  /// Obtiene el texto descriptivo del cambio
  String get descripcion {
    if (aumento) return 'Aumentó ${peso.abs().toStringAsFixed(2)} kg';
    if (disminuyo) return 'Bajó ${peso.abs().toStringAsFixed(2)} kg';
    return 'Se mantuvo igual';
  }

  @override
  String toString() => 'DiferenciasProgreso(peso: $peso kg)';
}

/// 📈 Estadísticas Generales de Progreso
///
/// Estadísticas globales calculadas sobre todo el historial de progreso.
@JsonSerializable()
class EstadisticasGeneralesProgreso {
  /// Total de registros de progreso
  @JsonKey(name: 'total_registros')
  final int totalRegistros;

  /// Peso promedio de todas las mediciones
  @JsonKey(name: 'peso_promedio')
  final double pesoPromedio;

  /// Peso mínimo registrado
  @JsonKey(name: 'peso_minimo')
  final double pesoMinimo;

  /// Peso máximo registrado
  @JsonKey(name: 'peso_maximo')
  final double pesoMaximo;

  /// Días totales de seguimiento
  @JsonKey(name: 'dias_seguimiento')
  final int diasSeguimiento;

  /// Frecuencia de registro (registros por día)
  @JsonKey(name: 'frecuencia_registro')
  final String frecuenciaRegistro;

  const EstadisticasGeneralesProgreso({
    required this.totalRegistros,
    required this.pesoPromedio,
    required this.pesoMinimo,
    required this.pesoMaximo,
    required this.diasSeguimiento,
    required this.frecuenciaRegistro,
  });

  factory EstadisticasGeneralesProgreso.fromJson(Map<String, dynamic> json) =>
      _$EstadisticasGeneralesProgresoFromJson(json);

  Map<String, dynamic> toJson() => _$EstadisticasGeneralesProgresoToJson(this);

  /// Rango de peso (diferencia entre máximo y mínimo)
  double get rangoPeso => pesoMaximo - pesoMinimo;

  @override
  String toString() {
    return 'EstadisticasGeneralesProgreso(total: $totalRegistros, promedio: $pesoPromedio kg, rango: $pesoMinimo-$pesoMaximo kg)';
  }
}
