// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'estadisticas_entrenamientos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EstadisticasEntrenamientos _$EstadisticasEntrenamientosFromJson(
  Map<String, dynamic> json,
) => EstadisticasEntrenamientos(
  periodo: json['periodo'] as String,
  resumen: ResumenEntrenamientos.fromJson(
    json['resumen'] as Map<String, dynamic>,
  ),
  rutinasMasUsadas: (json['rutinas_mas_usadas'] as List<dynamic>)
      .map((e) => RutinaMasUsada.fromJson(e as Map<String, dynamic>))
      .toList(),
  fechas: FechasEntrenamientos.fromJson(json['fechas'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EstadisticasEntrenamientosToJson(
  EstadisticasEntrenamientos instance,
) => <String, dynamic>{
  'periodo': instance.periodo,
  'resumen': instance.resumen,
  'rutinas_mas_usadas': instance.rutinasMasUsadas,
  'fechas': instance.fechas,
};

ResumenEntrenamientos _$ResumenEntrenamientosFromJson(
  Map<String, dynamic> json,
) => ResumenEntrenamientos(
  totalEntrenamientos: (json['total_entrenamientos'] as num).toInt(),
  totalHoras: json['total_horas'] as String,
  totalMinutos: (json['total_minutos'] as num).toInt(),
  duracionPromedioMinutos: json['duracion_promedio_minutos'] as String,
  entrenamientosCompletados: (json['entrenamientos_completados'] as num)
      .toInt(),
  entrenamientosIncompletos: (json['entrenamientos_incompletos'] as num)
      .toInt(),
  diasActivos: (json['dias_activos'] as num).toInt(),
  rachaActualDias: (json['racha_actual_dias'] as num).toInt(),
  frecuenciaSemanal: json['frecuencia_semanal'] as String,
);

Map<String, dynamic> _$ResumenEntrenamientosToJson(
  ResumenEntrenamientos instance,
) => <String, dynamic>{
  'total_entrenamientos': instance.totalEntrenamientos,
  'total_horas': instance.totalHoras,
  'total_minutos': instance.totalMinutos,
  'duracion_promedio_minutos': instance.duracionPromedioMinutos,
  'entrenamientos_completados': instance.entrenamientosCompletados,
  'entrenamientos_incompletos': instance.entrenamientosIncompletos,
  'dias_activos': instance.diasActivos,
  'racha_actual_dias': instance.rachaActualDias,
  'frecuencia_semanal': instance.frecuenciaSemanal,
};

RutinaMasUsada _$RutinaMasUsadaFromJson(Map<String, dynamic> json) =>
    RutinaMasUsada(
      id: (json['id'] as num).toInt(),
      nombre: json['nombre'] as String,
      vecesRealizada: (json['veces_realizada'] as num).toInt(),
      duracionPromedio: json['duracion_promedio'] as String,
    );

Map<String, dynamic> _$RutinaMasUsadaToJson(RutinaMasUsada instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nombre': instance.nombre,
      'veces_realizada': instance.vecesRealizada,
      'duracion_promedio': instance.duracionPromedio,
    };

FechasEntrenamientos _$FechasEntrenamientosFromJson(
  Map<String, dynamic> json,
) => FechasEntrenamientos(
  primerEntrenamiento: json['primer_entrenamiento'] == null
      ? null
      : DateTime.parse(json['primer_entrenamiento'] as String),
  ultimoEntrenamiento: json['ultimo_entrenamiento'] == null
      ? null
      : DateTime.parse(json['ultimo_entrenamiento'] as String),
);

Map<String, dynamic> _$FechasEntrenamientosToJson(
  FechasEntrenamientos instance,
) => <String, dynamic>{
  'primer_entrenamiento': instance.primerEntrenamiento?.toIso8601String(),
  'ultimo_entrenamiento': instance.ultimoEntrenamiento?.toIso8601String(),
};
