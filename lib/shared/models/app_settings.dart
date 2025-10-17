import 'package:json_annotation/json_annotation.dart';

part 'app_settings.g.dart';

/// ⚙️ Modelo de Configuraciones de la Aplicación
///
/// Gestiona las preferencias y configuraciones locales del usuario.
/// Se guarda en LocalStorage (SharedPreferences).
@JsonSerializable()
class AppSettings {
  /// Activar/desactivar notificaciones locales
  final bool notificationsEnabled;

  /// Tema de la aplicación (dark/light)
  /// Por ahora solo dark, pero preparado para futuro
  final String theme;

  /// Idioma de la aplicación (es/en)
  final String language;

  /// Mostrar onboarding al iniciar (primera vez)
  final bool showOnboarding;

  /// Versión de la app cuando se guardó la configuración
  final String? appVersion;

  /// Última fecha de sincronización de datos
  @JsonKey(name: 'last_sync')
  final DateTime? lastSync;

  /// Limpiar caché automáticamente (días)
  final int autoClearCacheDays;

  /// Recordar sesión (mantener login)
  final bool rememberSession;

  const AppSettings({
    this.notificationsEnabled = true,
    this.theme = 'dark',
    this.language = 'es',
    this.showOnboarding = true,
    this.appVersion,
    this.lastSync,
    this.autoClearCacheDays = 30,
    this.rememberSession = true,
  });

  /// Factory constructor para crear AppSettings desde JSON
  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);

  /// Convierte AppSettings a JSON
  Map<String, dynamic> toJson() => _$AppSettingsToJson(this);

  /// Crea una copia con campos actualizados
  AppSettings copyWith({
    bool? notificationsEnabled,
    String? theme,
    String? language,
    bool? showOnboarding,
    String? appVersion,
    DateTime? lastSync,
    int? autoClearCacheDays,
    bool? rememberSession,
  }) {
    return AppSettings(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      theme: theme ?? this.theme,
      language: language ?? this.language,
      showOnboarding: showOnboarding ?? this.showOnboarding,
      appVersion: appVersion ?? this.appVersion,
      lastSync: lastSync ?? this.lastSync,
      autoClearCacheDays: autoClearCacheDays ?? this.autoClearCacheDays,
      rememberSession: rememberSession ?? this.rememberSession,
    );
  }

  /// Configuración por defecto
  factory AppSettings.defaults() => const AppSettings();

  /// Verifica si es la primera vez que abre la app
  bool get isFirstTime => showOnboarding;

  /// Verifica si el tema es oscuro
  bool get isDarkTheme => theme == 'dark';

  /// Verifica si necesita sincronización (más de 24 horas)
  bool get needsSync {
    if (lastSync == null) return true;
    final now = DateTime.now();
    final difference = now.difference(lastSync!);
    return difference.inHours > 24;
  }

  @override
  String toString() {
    return 'AppSettings(notifications: $notificationsEnabled, theme: $theme, language: $language, onboarding: $showOnboarding)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AppSettings &&
        other.notificationsEnabled == notificationsEnabled &&
        other.theme == theme &&
        other.language == language &&
        other.showOnboarding == showOnboarding &&
        other.appVersion == appVersion &&
        other.lastSync == lastSync &&
        other.autoClearCacheDays == autoClearCacheDays &&
        other.rememberSession == rememberSession;
  }

  @override
  int get hashCode {
    return notificationsEnabled.hashCode ^
        theme.hashCode ^
        language.hashCode ^
        showOnboarding.hashCode ^
        appVersion.hashCode ^
        lastSync.hashCode ^
        autoClearCacheDays.hashCode ^
        rememberSession.hashCode;
  }
}
