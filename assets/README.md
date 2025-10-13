# 📦 Assets - Black Gym App

Este directorio contiene todos los recursos estáticos de la aplicación.

## 📁 Estructura

```
assets/
├── images/           # Imágenes y logos
│   └── logo-black-gym.webp  ✅ Logo principal de Black Gym
└── icons/            # Iconos personalizados (si los hubiera)
```

## 🎨 Imágenes Disponibles

### Logo Principal
- **Archivo:** `logo-black-gym.webp`
- **Uso:** 
  - Splash screen
  - AppBar
  - Login/Register screens
  - Pantalla "Acerca de"

**Ejemplo de uso:**
```dart
Image.asset(
  'assets/images/logo-black-gym.webp',
  width: 200,
  height: 200,
)
```

## 🔷 Sistema de Iconos

La app utiliza **iconos de Flutter nativos** (no necesitamos archivos locales):

### Material Icons (por defecto)
```dart
Icon(Icons.home)
Icon(Icons.shopping_cart)
Icon(Icons.fitness_center)
Icon(Icons.bar_chart)
Icon(Icons.person)
```

### Iconos Disponibles

#### Navegación Principal (Bottom Nav)
- 🏠 **Home:** `Icons.home` / `Icons.home_outlined`
- 🛒 **Tienda:** `Icons.shopping_bag` / `Icons.shopping_bag_outlined`
- 💪 **Rutinas:** `Icons.fitness_center`
- 📊 **Progreso:** `Icons.show_chart` / `Icons.analytics`
- 👤 **Perfil:** `Icons.person` / `Icons.person_outlined`

#### Acciones Comunes
- 🔍 **Búsqueda:** `Icons.search`
- ➕ **Agregar:** `Icons.add` / `Icons.add_circle`
- ✏️ **Editar:** `Icons.edit`
- 🗑️ **Eliminar:** `Icons.delete`
- ✅ **Confirmar:** `Icons.check` / `Icons.check_circle`
- ❌ **Cerrar:** `Icons.close`
- ⬅️ **Atrás:** `Icons.arrow_back`
- ➡️ **Siguiente:** `Icons.arrow_forward`
- 🔄 **Actualizar:** `Icons.refresh`
- 💾 **Guardar:** `Icons.save`

#### Fitness & Entrenamiento
- 🏋️ **Ejercicio:** `Icons.fitness_center`
- 🏃 **Cardio:** `Icons.directions_run`
- 🎯 **Objetivo:** `Icons.flag`
- ⏱️ **Tiempo:** `Icons.timer`
- 🔥 **Calorías:** `Icons.local_fire_department`
- 📈 **Progreso:** `Icons.trending_up`
- 📉 **Descenso:** `Icons.trending_down`
- 🏆 **Logro:** `Icons.emoji_events`
- ⚡ **Energía:** `Icons.flash_on`

#### E-Commerce
- 🛍️ **Productos:** `Icons.inventory_2`
- 📦 **Orden:** `Icons.shopping_bag`
- 💳 **Pago:** `Icons.payment`
- 🚚 **Envío:** `Icons.local_shipping`
- ✅ **Completado:** `Icons.check_circle`
- ⏳ **Pendiente:** `Icons.pending`
- 🏷️ **Categoría:** `Icons.category`
- ⭐ **Favorito:** `Icons.star` / `Icons.star_border`

#### Usuario & Perfil
- 👤 **Usuario:** `Icons.person`
- 🔐 **Seguridad:** `Icons.lock`
- 🔓 **Desbloquear:** `Icons.lock_open`
- 📧 **Email:** `Icons.email`
- 📱 **Teléfono:** `Icons.phone`
- 📍 **Ubicación:** `Icons.location_on`
- ⚙️ **Configuración:** `Icons.settings`
- 🚪 **Salir:** `Icons.logout`

#### IA & Especiales
- 🤖 **IA:** `Icons.psychology` / `Icons.auto_awesome`
- ✨ **Recomendado:** `Icons.recommend`
- 💡 **Sugerencia:** `Icons.lightbulb`
- 🎲 **Generar:** `Icons.casino`

#### Estados & Feedback
- ℹ️ **Info:** `Icons.info`
- ⚠️ **Advertencia:** `Icons.warning`
- ❗ **Error:** `Icons.error`
- ✅ **Éxito:** `Icons.check_circle`
- 📊 **Estadísticas:** `Icons.bar_chart`
- 📅 **Calendario:** `Icons.calendar_today`
- 🕐 **Hora:** `Icons.access_time`

## 🎨 Colores del Brand

Para usar con iconos:
```dart
// Verde neón principal
color: Color(0xFF00FF41)

// Blanco
color: Colors.white

// Gris claro
color: Color(0xFF4A4A4A)
```

## 📝 Notas

- **Material Icons** viene incluido con Flutter (no necesita instalación adicional)
- Los iconos se adaptan automáticamente al tema de la app
- Tamaño por defecto: 24.0 (ajustable con `size` parameter)
- Color por defecto: Theme color (ajustable con `color` parameter)

## 🔮 Futuros Assets

Si en el futuro necesitas agregar más recursos:

### Imágenes
- Placeholder para productos sin imagen
- Ilustraciones para empty states
- Imágenes de onboarding
- Badges de logros

### Iconos Personalizados
Si necesitas iconos custom:
1. Exportar desde Figma/Illustrator como SVG
2. Guardar en `assets/icons/`
3. Usar con `flutter_svg` (ya instalado)

```dart
import 'package:flutter_svg/flutter_svg.dart';

SvgPicture.asset(
  'assets/icons/custom_icon.svg',
  width: 24,
  height: 24,
  color: Color(0xFF00FF41),
)
```

---

**Última actualización:** 11 de octubre de 2025
