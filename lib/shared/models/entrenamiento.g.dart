// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entrenamiento.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Entrenamiento _$EntrenamientoFromJson(Map<String, dynamic> json) =>
    Entrenamiento(
      id: (json['id'] as num).toInt(),
      usuarioId: (json['usuario_id'] as num).toInt(),
      rutinaId: (json['rutina_id'] as num?)?.toInt(),
      rutinaNombre: json['rutina_nombre'] as String?,
      rutinaDescripcion: json['rutina_descripcion'] as String?,
      duracionMinutos: (json['duracion_minutos'] as num).toInt(),
      notas: json['notas'] as String?,
      fechaEntrenamiento: DateTime.parse(json['fecha_entrenamiento'] as String),
      completado: json['completado'] as bool? ?? true,
    );

Map<String, dynamic> _$EntrenamientoToJson(Entrenamiento instance) =>
    <String, dynamic>{
      'id': instance.id,
      'usuario_id': instance.usuarioId,
      'rutina_id': instance.rutinaId,
      'rutina_nombre': instance.rutinaNombre,
      'rutina_descripcion': instance.rutinaDescripcion,
      'duracion_minutos': instance.duracionMinutos,
      'notas': instance.notas,
      'fecha_entrenamiento': instance.fechaEntrenamiento.toIso8601String(),
      'completado': instance.completado,
    };
