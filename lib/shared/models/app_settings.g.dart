// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => AppSettings(
  notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
  theme: json['theme'] as String? ?? 'dark',
  language: json['language'] as String? ?? 'es',
  showOnboarding: json['showOnboarding'] as bool? ?? true,
  appVersion: json['appVersion'] as String?,
  lastSync: json['last_sync'] == null
      ? null
      : DateTime.parse(json['last_sync'] as String),
  autoClearCacheDays: (json['autoClearCacheDays'] as num?)?.toInt() ?? 30,
  rememberSession: json['rememberSession'] as bool? ?? true,
);

Map<String, dynamic> _$AppSettingsToJson(AppSettings instance) =>
    <String, dynamic>{
      'notificationsEnabled': instance.notificationsEnabled,
      'theme': instance.theme,
      'language': instance.language,
      'showOnboarding': instance.showOnboarding,
      'appVersion': instance.appVersion,
      'last_sync': instance.lastSync?.toIso8601String(),
      'autoClearCacheDays': instance.autoClearCacheDays,
      'rememberSession': instance.rememberSession,
    };
