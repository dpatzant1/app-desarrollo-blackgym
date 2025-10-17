// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progreso.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Progreso _$ProgresoFromJson(Map<String, dynamic> json) => Progreso(
  id: (json['id'] as num).toInt(),
  usuarioId: (json['usuario_id'] as num).toInt(),
  peso: (json['peso'] as num).toDouble(),
  notas: json['notas'] as String?,
  fechaMedicion: DateTime.parse(json['fecha_medicion'] as String),
);

Map<String, dynamic> _$ProgresoToJson(Progreso instance) => <String, dynamic>{
  'id': instance.id,
  'usuario_id': instance.usuarioId,
  'peso': instance.peso,
  'notas': instance.notas,
  'fecha_medicion': instance.fechaMedicion.toIso8601String(),
};
