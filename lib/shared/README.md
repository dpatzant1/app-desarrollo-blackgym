# 🤝 Shared - Recursos Compartidos

Esta carpeta contiene recursos compartidos entre múltiples features.

## 📁 Estructura

### `models/`
Modelos de datos utilizados en toda la aplicación.
- **user.dart**: Modelo de usuario
- **producto.dart**: Modelo de producto
- **categoria.dart**: Modelo de categoría
- **orden.dart**: Modelo de orden
- **rutina.dart**: Modelo de rutina
- **recomendacion.dart**: Modelo de recomendación
- **api_response.dart**: Wrapper de respuestas API

Cada modelo incluye:
- Propiedades
- Constructor
- `fromJson()` - Deserialización
- `toJson()` - Serialización
- `copyWith()` - Copia inmutable

### `services/`
Servicios para comunicación con el backend.
- **auth_service.dart**: Autenticación (login, registro)
- **productos_service.dart**: Gestión de productos
- **categorias_service.dart**: Gestión de categorías
- **ordenes_service.dart**: Gestión de órdenes
- **rutinas_service.dart**: Gestión de rutinas
- **recomendaciones_service.dart**: Recomendaciones IA
- **profile_service.dart**: Gestión de perfil

Cada servicio:
- Usa `ApiClient` de `core/network/`
- Retorna modelos de `shared/models/`
- Maneja errores con `try-catch`
- Usa async/await

### `providers/`
Providers globales compartidos entre features.
- **auth_provider.dart**: Estado de autenticación global
- **cart_provider.dart**: Estado del carrito de compras
- **user_provider.dart**: Datos del usuario actual

### `widgets/`
Widgets compartidos entre features (que no sean core).
- **product_card.dart**: Card de producto
- **category_chip.dart**: Chip de categoría
- **bottom_nav_bar.dart**: Barra de navegación inferior
- Widgets específicos pero reutilizables

## 🎯 Diferencia entre Core y Shared

| Core | Shared |
|------|--------|
| Funcionalidad base | Recursos de negocio |
| Sin lógica de negocio | Con lógica de negocio |
| Widgets genéricos | Widgets de dominio |
| Utilidades generales | Modelos y servicios |

## 📝 Ejemplo de Modelo

```dart
// shared/models/user.dart
class User {
  final int id;
  final String nombre;
  final String email;
  
  User({
    required this.id,
    required this.nombre,
    required this.email,
  });
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      nombre: json['nombre'],
      email: json['email'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
    };
  }
}
```

## 📝 Ejemplo de Servicio

```dart
// shared/services/productos_service.dart
class ProductosService {
  final ApiClient _apiClient;
  
  ProductosService(this._apiClient);
  
  Future<List<Producto>> getProductos() async {
    try {
      final response = await _apiClient.get('/productos');
      final List<dynamic> data = response.data['data']['productos'];
      return data.map((json) => Producto.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Error al obtener productos: $e');
    }
  }
}
```

---

**Última actualización:** 11 de octubre de 2025
