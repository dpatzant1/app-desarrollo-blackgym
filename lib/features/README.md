# 🎯 Features - Módulos por Funcionalidad

Esta carpeta contiene todos los módulos de la aplicación organizados por funcionalidad.

## 📁 Módulos

### `auth/` - Autenticación
**Responsable:** Tú
- Login y registro
- Recuperación de contraseña
- Gestión de sesión
- Guards de navegación

### `home/` - Pantalla Principal
**Responsable:** Tú
- Dashboard principal
- Resumen de actividades
- Accesos rápidos
- Navegación principal (Bottom Nav)

### `shop/` - Tienda E-Commerce
**Responsable:** Tú
- Catálogo de productos
- Búsqueda y filtros
- Carrito de compras
- Checkout y órdenes
- Historial de compras

### `routines/` - Rutinas con IA
**Responsable:** Tú
- Generación de rutinas con IA (Gemini)
- Crear rutinas manuales
- Ver y editar rutinas
- Marcar rutina activa

### `progress/` - Progreso y Entrenamientos
**Responsable:** Tu compañero 👥
- Registro de mediciones (peso, medidas)
- Historial de progreso
- Gráficas de evolución
- Registro de entrenamientos
- Estadísticas

### `recommendations/` - Recomendaciones IA
**Responsable:** Tú
- Productos recomendados por IA
- Regenerar recomendaciones
- Marcar como vistas
- Estadísticas de recomendaciones

### `profile/` - Perfil y Configuración
**Responsable:** Tu compañero 👥
- Ver y editar perfil
- Cambiar contraseña
- Datos fitness
- Configuración de la app
- Cerrar sesión

## 🏗️ Estructura Interna de un Feature

Cada feature puede tener su propia estructura:

```
feature_name/
├── screens/          # Pantallas del feature
│   ├── main_screen.dart
│   └── detail_screen.dart
├── widgets/          # Widgets específicos
│   ├── item_card.dart
│   └── custom_button.dart
├── providers/        # Providers del feature
│   └── feature_provider.dart
└── models/           # Modelos específicos (opcional)
    └── feature_model.dart
```

## 🎯 Principios

Cada feature debe ser:
- ✅ **Independiente**: Mínimas dependencias entre features
- ✅ **Cohesivo**: Toda funcionalidad relacionada en un solo lugar
- ✅ **Reutilizable**: Usar widgets de `core/` y `shared/`
- ✅ **Testeable**: Lógica separada de UI

## 🔄 Comunicación entre Features

Para comunicación entre features, usar:
- **Shared Models**: `shared/models/`
- **Shared Services**: `shared/services/`
- **Shared Providers**: `shared/providers/`
- **Navegación**: `config/routes.dart`

## 📝 Ejemplo

```dart
// feature/shop/screens/shop_screen.dart
class ShopScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(title: 'Tienda'),
      body: ProductGrid(),
    );
  }
}
```

---

**Última actualización:** 11 de octubre de 2025
