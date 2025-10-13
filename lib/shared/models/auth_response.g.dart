// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) => AuthResponse(
  usuario: User.fromJson(json['usuario'] as Map<String, dynamic>),
  token: json['token'] as String,
  mensaje: json['mensaje'] as String?,
  expiresAt: json['expires_at'] == null
      ? null
      : DateTime.parse(json['expires_at'] as String),
);

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      'usuario': instance.usuario,
      'token': instance.token,
      'mensaje': instance.mensaje,
      'expires_at': instance.expiresAt?.toIso8601String(),
    };
