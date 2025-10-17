// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: (json['id'] as num).toInt(),
  nombre: json['nombre'] as String,
  email: json['email'] as String,
  objetivo: json['objetivo'] as String?,
  peso: (json['peso'] as num?)?.toDouble(),
  altura: (json['altura'] as num?)?.toDouble(),
  activo: json['activo'] as bool?,
  fechaRegistro: json['fecha_registro'] == null
      ? null
      : DateTime.parse(json['fecha_registro'] as String),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'nombre': instance.nombre,
  'email': instance.email,
  'objetivo': instance.objetivo,
  'peso': instance.peso,
  'altura': instance.altura,
  'activo': instance.activo,
  'fecha_registro': instance.fechaRegistro?.toIso8601String(),
  'created_at': instance.createdAt?.toIso8601String(),
};
