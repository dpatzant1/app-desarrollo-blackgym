// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'estadisticas_progreso.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EstadisticasProgreso _$EstadisticasProgresoFromJson(
  Map<String, dynamic> json,
) => EstadisticasProgreso(
  comparacion: ComparacionProgreso.fromJson(
    json['comparacion'] as Map<String, dynamic>,
  ),
  estadisticas: EstadisticasGeneralesProgreso.fromJson(
    json['estadisticas'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$EstadisticasProgresoToJson(
  EstadisticasProgreso instance,
) => <String, dynamic>{
  'comparacion': instance.comparacion,
  'estadisticas': instance.estadisticas,
};

ComparacionProgreso _$ComparacionProgresoFromJson(Map<String, dynamic> json) =>
    ComparacionProgreso(
      inicial: MedicionProgreso.fromJson(
        json['inicial'] as Map<String, dynamic>,
      ),
      actual: MedicionProgreso.fromJson(json['actual'] as Map<String, dynamic>),
      diferencias: DiferenciasProgreso.fromJson(
        json['diferencias'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ComparacionProgresoToJson(
  ComparacionProgreso instance,
) => <String, dynamic>{
  'inicial': instance.inicial,
  'actual': instance.actual,
  'diferencias': instance.diferencias,
};

MedicionProgreso _$MedicionProgresoFromJson(Map<String, dynamic> json) =>
    MedicionProgreso(
      peso: (json['peso'] as num).toDouble(),
      fecha: DateTime.parse(json['fecha'] as String),
    );

Map<String, dynamic> _$MedicionProgresoToJson(MedicionProgreso instance) =>
    <String, dynamic>{
      'peso': instance.peso,
      'fecha': instance.fecha.toIso8601String(),
    };

DiferenciasProgreso _$DiferenciasProgresoFromJson(Map<String, dynamic> json) =>
    DiferenciasProgreso(peso: (json['peso'] as num).toDouble());

Map<String, dynamic> _$DiferenciasProgresoToJson(
  DiferenciasProgreso instance,
) => <String, dynamic>{'peso': instance.peso};

EstadisticasGeneralesProgreso _$EstadisticasGeneralesProgresoFromJson(
  Map<String, dynamic> json,
) => EstadisticasGeneralesProgreso(
  totalRegistros: (json['total_registros'] as num).toInt(),
  pesoPromedio: (json['peso_promedio'] as num).toDouble(),
  pesoMinimo: (json['peso_minimo'] as num).toDouble(),
  pesoMaximo: (json['peso_maximo'] as num).toDouble(),
  diasSeguimiento: (json['dias_seguimiento'] as num).toInt(),
  frecuenciaRegistro: json['frecuencia_registro'] as String,
);

Map<String, dynamic> _$EstadisticasGeneralesProgresoToJson(
  EstadisticasGeneralesProgreso instance,
) => <String, dynamic>{
  'total_registros': instance.totalRegistros,
  'peso_promedio': instance.pesoPromedio,
  'peso_minimo': instance.pesoMinimo,
  'peso_maximo': instance.pesoMaximo,
  'dias_seguimiento': instance.diasSeguimiento,
  'frecuencia_registro': instance.frecuenciaRegistro,
};
