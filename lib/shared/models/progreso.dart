import 'package:json_annotation/json_annotation.dart';

part 'progreso.g.dart';

/// 📈 Modelo de Progreso Físico
///
/// Representa una medición de progreso del usuario en su tracking fitness.
/// Incluye peso, medidas corporales opcionales y notas.
@JsonSerializable()
class Progreso {
  /// ID único del registro de progreso
  final int id;

  /// ID del usuario al que pertenece esta medición
  @JsonKey(name: 'usuario_id')
  final int usuarioId;

  /// Peso del usuario en kilogramos
  final double peso;

  /// Notas adicionales sobre esta medición (opcional)
  /// Ejemplo: "Me siento con más energía", "Aumenté 5kg en press banca"
  final String? notas;

  /// Fecha y hora en que se realizó la medición
  @JsonKey(name: 'fecha_medicion')
  final DateTime fechaMedicion;

  const Progreso({
    required this.id,
    required this.usuarioId,
    required this.peso,
    this.notas,
    required this.fechaMedicion,
  });

  /// Factory constructor para crear un Progreso desde JSON
  factory Progreso.fromJson(Map<String, dynamic> json) =>
      _$ProgresoFromJson(json);

  /// Convierte el Progreso a JSON
  Map<String, dynamic> toJson() => _$ProgresoToJson(this);

  /// Crea una copia del progreso con campos actualizados
  Progreso copyWith({
    int? id,
    int? usuarioId,
    double? peso,
    String? notas,
    DateTime? fechaMedicion,
  }) {
    return Progreso(
      id: id ?? this.id,
      usuarioId: usuarioId ?? this.usuarioId,
      peso: peso ?? this.peso,
      notas: notas ?? this.notas,
      fechaMedicion: fechaMedicion ?? this.fechaMedicion,
    );
  }

  /// Verifica si tiene notas
  bool get tieneNotas => notas != null && notas!.isNotEmpty;

  /// Obtiene la fecha formateada (solo fecha, sin hora)
  String get fechaFormateada {
    final fecha = fechaMedicion;
    return '${fecha.day.toString().padLeft(2, '0')}/'
        '${fecha.month.toString().padLeft(2, '0')}/'
        '${fecha.year}';
  }

  @override
  String toString() {
    return 'Progreso(id: $id, usuarioId: $usuarioId, peso: $peso kg, fecha: $fechaFormateada)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Progreso &&
        other.id == id &&
        other.usuarioId == usuarioId &&
        other.peso == peso &&
        other.notas == notas &&
        other.fechaMedicion == fechaMedicion;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        usuarioId.hashCode ^
        peso.hashCode ^
        notas.hashCode ^
        fechaMedicion.hashCode;
  }
}
