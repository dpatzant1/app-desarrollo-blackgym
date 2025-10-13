import 'package:json_annotation/json_annotation.dart';
import 'user.dart';

part 'auth_response.g.dart';

/// 🔐 Modelo de Respuesta de Autenticación
/// 
/// Representa la respuesta del backend después de un login o registro exitoso.
/// Contiene el usuario autenticado y el token JWT.
@JsonSerializable()
class AuthResponse {
  /// Usuario autenticado con sus datos completos
  final User usuario;

  /// Token JWT para autenticar requests posteriores
  /// Este token debe guardarse de forma segura en SecureStorage
  final String token;

  /// Mensaje opcional del servidor (ej: "Bienvenido de nuevo")
  /// Puede ser usado para mostrar un mensaje al usuario
  final String? mensaje;

  /// Fecha de expiración del token (opcional)
  /// Si el backend la proporciona, puede usarse para validar el token
  @JsonKey(name: 'expires_at')
  final DateTime? expiresAt;

  const AuthResponse({
    required this.usuario,
    required this.token,
    this.mensaje,
    this.expiresAt,
  });

  /// Factory constructor para crear un AuthResponse desde JSON
  factory AuthResponse.fromJson(Map<String, dynamic> json) => _$AuthResponseFromJson(json);

  /// Convierte el AuthResponse a JSON
  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);

  /// Verifica si el token está expirado (si hay fecha de expiración)
  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  /// Obtiene el tiempo restante antes de que expire el token
  /// Retorna null si no hay fecha de expiración
  Duration? get timeUntilExpiration {
    if (expiresAt == null) return null;
    return expiresAt!.difference(DateTime.now());
  }

  @override
  String toString() {
    return 'AuthResponse(usuario: $usuario, token: ${token.substring(0, 20)}..., mensaje: $mensaje)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AuthResponse &&
        other.usuario == usuario &&
        other.token == token &&
        other.mensaje == mensaje &&
        other.expiresAt == expiresAt;
  }

  @override
  int get hashCode {
    return usuario.hashCode ^
        token.hashCode ^
        mensaje.hashCode ^
        expiresAt.hashCode;
  }
}
