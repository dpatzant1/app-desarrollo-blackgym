import 'package:json_annotation/json_annotation.dart';

part 'entrenamiento.g.dart';

/// 🏋️ Modelo de Entrenamiento
///
/// Representa una sesión de entrenamiento completada por el usuario.
/// Puede estar asociada a una rutina o ser un entrenamiento libre.
@JsonSerializable()
class Entrenamiento {
  /// ID único del entrenamiento
  final int id;

  /// ID del usuario que realizó el entrenamiento
  @JsonKey(name: 'usuario_id')
  final int usuarioId;

  /// ID de la rutina seguida (opcional)
  /// Null si fue un entrenamiento libre sin rutina específica
  @JsonKey(name: 'rutina_id')
  final int? rutinaId;

  /// Nombre de la rutina (si está asociado a una)
  /// Este campo viene del JOIN con la tabla rutinas
  @JsonKey(name: 'rutina_nombre')
  final String? rutinaNombre;

  /// Descripción de la rutina (si está asociado a una)
  @JsonKey(name: 'rutina_descripcion')
  final String? rutinaDescripcion;

  /// Duración del entrenamiento en minutos
  @JsonKey(name: 'duracion_minutos')
  final int duracionMinutos;

  /// Notas adicionales sobre el entrenamiento (opcional)
  /// Ejemplo: "Aumenté 5kg en sentadilla", "Buena sesión de cardio"
  final String? notas;

  /// Fecha y hora en que se realizó el entrenamiento
  @JsonKey(name: 'fecha_entrenamiento')
  final DateTime fechaEntrenamiento;

  /// Indica si el entrenamiento fue completado
  /// true = completado, false = incompleto/abandonado
  final bool completado;

  const Entrenamiento({
    required this.id,
    required this.usuarioId,
    this.rutinaId,
    this.rutinaNombre,
    this.rutinaDescripcion,
    required this.duracionMinutos,
    this.notas,
    required this.fechaEntrenamiento,
    this.completado = true,
  });

  /// Factory constructor para crear un Entrenamiento desde JSON
  factory Entrenamiento.fromJson(Map<String, dynamic> json) =>
      _$EntrenamientoFromJson(json);

  /// Convierte el Entrenamiento a JSON
  Map<String, dynamic> toJson() => _$EntrenamientoToJson(this);

  /// Crea una copia del entrenamiento con campos actualizados
  Entrenamiento copyWith({
    int? id,
    int? usuarioId,
    int? rutinaId,
    String? rutinaNombre,
    String? rutinaDescripcion,
    int? duracionMinutos,
    String? notas,
    DateTime? fechaEntrenamiento,
    bool? completado,
  }) {
    return Entrenamiento(
      id: id ?? this.id,
      usuarioId: usuarioId ?? this.usuarioId,
      rutinaId: rutinaId ?? this.rutinaId,
      rutinaNombre: rutinaNombre ?? this.rutinaNombre,
      rutinaDescripcion: rutinaDescripcion ?? this.rutinaDescripcion,
      duracionMinutos: duracionMinutos ?? this.duracionMinutos,
      notas: notas ?? this.notas,
      fechaEntrenamiento: fechaEntrenamiento ?? this.fechaEntrenamiento,
      completado: completado ?? this.completado,
    );
  }

  /// Verifica si el entrenamiento está asociado a una rutina
  bool get tieneRutina => rutinaId != null;

  /// Verifica si tiene notas
  bool get tieneNotas => notas != null && notas!.isNotEmpty;

  /// Obtiene la duración en formato de horas y minutos
  /// Ejemplo: "1h 30min" o "45min"
  String get duracionFormateada {
    final horas = duracionMinutos ~/ 60;
    final minutos = duracionMinutos % 60;

    if (horas > 0) {
      return minutos > 0 ? '${horas}h ${minutos}min' : '${horas}h';
    }
    return '${minutos}min';
  }

  /// Obtiene la fecha formateada (solo fecha, sin hora)
  String get fechaFormateada {
    final fecha = fechaEntrenamiento;
    return '${fecha.day.toString().padLeft(2, '0')}/'
        '${fecha.month.toString().padLeft(2, '0')}/'
        '${fecha.year}';
  }

  /// Obtiene el título del entrenamiento
  /// Usa el nombre de la rutina si existe, o "Entrenamiento libre"
  String get titulo => rutinaNombre ?? 'Entrenamiento libre';

  @override
  String toString() {
    return 'Entrenamiento(id: $id, titulo: $titulo, duracion: $duracionFormateada, fecha: $fechaFormateada, completado: $completado)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Entrenamiento &&
        other.id == id &&
        other.usuarioId == usuarioId &&
        other.rutinaId == rutinaId &&
        other.rutinaNombre == rutinaNombre &&
        other.rutinaDescripcion == rutinaDescripcion &&
        other.duracionMinutos == duracionMinutos &&
        other.notas == notas &&
        other.fechaEntrenamiento == fechaEntrenamiento &&
        other.completado == completado;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        usuarioId.hashCode ^
        rutinaId.hashCode ^
        rutinaNombre.hashCode ^
        rutinaDescripcion.hashCode ^
        duracionMinutos.hashCode ^
        notas.hashCode ^
        fechaEntrenamiento.hashCode ^
        completado.hashCode;
  }
}
