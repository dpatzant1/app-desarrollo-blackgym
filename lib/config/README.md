# ⚙️ Config - Configuración Global

Esta carpeta contiene todos los archivos de configuración global de la aplicación.

## 📄 Archivos

### `constants.dart`
Constantes utilizadas en toda la aplicación.
- URLs base del backend
- Timeouts de API
- Límites de paginación
- Textos constantes
- Códigos de error

### `environment.dart`
Variables de entorno y configuración según el ambiente (desarrollo/producción).
- API URLs
- Flags de features
- Configuración de logging
- Timeouts específicos

### `theme.dart`
Sistema de tema de la aplicación.
- **AppColors**: Paleta de colores (verde neón #00FF41, negros, grises)
- **AppTextStyles**: Estilos de texto (Roboto, tamaños, pesos)
- **ThemeData**: Tema de Material Design
- Estilos personalizados para botones, inputs, cards

### `routes.dart` ✅ (Fase 1.7)
Sistema completo de navegación con GoRouter (780 líneas).
- **20+ rutas definidas** (públicas y protegidas)
- **Guards automáticos** de autenticación con JWT
- **Transiciones personalizadas** (fade, slide)
- **Helpers de navegación** (navigateTo, goBack, etc.)
- **Página de error 404** personalizada
- **Integración con SecureStorage** para verificar sesión
- Ver `FASE_1.7_COMPLETADA.md` para documentación completa

## 🎨 Paleta de Colores Black Gym

```dart
// Verde neón principal
static const Color neonGreen = Color(0xFF00FF41);

// Negros y grises
static const Color black = Color(0xFF000000);
static const Color darkGrey = Color(0xFF1A1A1A);
static const Color mediumGrey = Color(0xFF2D2D2D);
static const Color lightGrey = Color(0xFF4A4A4A);
```

## 🔗 Ejemplo de Uso

```dart
import 'package:blackgym_app/config/constants.dart';
import 'package:blackgym_app/config/theme.dart';
import 'package:blackgym_app/config/routes.dart';

// Usar constantes
final apiUrl = AppConstants.apiUrl;

// Usar colores
Container(
  color: AppColors.neonGreen,
  child: Text(
    'Black Gym',
    style: AppTextStyles.h1,
  ),
);

// Navegar
context.go(AppRoutes.home);
```

---

**Última actualización:** 11 de octubre de 2025
