import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

/// 👤 Modelo de Usuario
///
/// Representa los datos del usuario autenticado en la aplicación.
/// Incluye información personal y datos fitness opcionales.
@JsonSerializable()
class User {
  /// ID único del usuario en la base de datos
  final int id;

  /// Nombre completo del usuario
  final String nombre;

  /// Email del usuario (único, usado para login)
  final String email;

  /// Objetivo fitness del usuario (bajar peso, ganar músculo, mantenerse, etc.)
  /// Opcional - puede ser null si el usuario no lo ha definido
  final String? objetivo;

  /// Peso del usuario en kilogramos
  /// Opcional - puede ser null si el usuario no lo ha registrado
  final double? peso;

  /// Altura del usuario en centímetros
  /// Opcional - puede ser null si el usuario no lo ha registrado
  final double? altura;

  /// Estado del usuario (activo/inactivo)
  /// Opcional - por defecto true
  final bool? activo;

  /// Fecha de registro del usuario
  /// Opcional - puede venir del backend
  @JsonKey(name: 'fecha_registro')
  final DateTime? fechaRegistro;

  /// Fecha de creación de la cuenta (alias de fecha_registro)
  /// Opcional - puede venir del backend
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  const User({
    required this.id,
    required this.nombre,
    required this.email,
    this.objetivo,
    this.peso,
    this.altura,
    this.activo,
    this.fechaRegistro,
    this.createdAt,
  });

  /// Factory constructor para crear un User desde JSON
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// Convierte el User a JSON
  Map<String, dynamic> toJson() => _$UserToJson(this);

  /// Crea una copia del usuario con campos actualizados
  User copyWith({
    int? id,
    String? nombre,
    String? email,
    String? objetivo,
    double? peso,
    double? altura,
    bool? activo,
    DateTime? fechaRegistro,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      objetivo: objetivo ?? this.objetivo,
      peso: peso ?? this.peso,
      altura: altura ?? this.altura,
      activo: activo ?? this.activo,
      fechaRegistro: fechaRegistro ?? this.fechaRegistro,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Verifica si el usuario tiene datos fitness completos
  bool get hasFitnessData => objetivo != null && peso != null && altura != null;

  /// Calcula el IMC (Índice de Masa Corporal) si hay datos disponibles
  /// Retorna null si no hay peso o altura
  double? get imc {
    if (peso == null || altura == null || altura == 0) return null;
    // IMC = peso (kg) / (altura (m))^2
    final alturaEnMetros = altura! / 100;
    return peso! / (alturaEnMetros * alturaEnMetros);
  }

  @override
  String toString() {
    return 'User(id: $id, nombre: $nombre, email: $email, objetivo: $objetivo, peso: $peso, altura: $altura, activo: $activo)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is User &&
        other.id == id &&
        other.nombre == nombre &&
        other.email == email &&
        other.objetivo == objetivo &&
        other.peso == peso &&
        other.altura == altura &&
        other.activo == activo &&
        other.fechaRegistro == fechaRegistro &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        nombre.hashCode ^
        email.hashCode ^
        objetivo.hashCode ^
        peso.hashCode ^
        altura.hashCode ^
        activo.hashCode ^
        fechaRegistro.hashCode ^
        createdAt.hashCode;
  }
}
