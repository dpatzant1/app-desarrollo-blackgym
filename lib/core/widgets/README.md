# 🧩 Core Widgets - Widgets Base Reutilizables

Widgets personalizados de Black Gym con estilo verde neón sobre negro.

---

## 📦 Widgets Disponibles

### 1. **AppButton** - Botones personalizados

```dart
import 'package:blackgym_app/core/widgets/app_button.dart';

// Botón sólido (primario)
AppButton(
  text: 'Iniciar Sesión',
  onPressed: () {},
  icon: Icons.login,
)

// Botón outlined
AppButton(
  text: 'Cancelar',
  onPressed: () {},
  isOutlined: true,
)

// Botón con loading
AppButton(
  text: 'Guardando...',
  onPressed: null,
  isLoading: true,
)

// Botón de texto simple
AppTextButton(
  text: '¿Olvidaste tu contraseña?',
  onPressed: () {},
)

// Botón con solo ícono
AppIconButton(
  icon: Icons.favorite,
  onPressed: () {},
)
```

**Propiedades:**
- `text` - Texto del botón
- `onPressed` - Callback al presionar
- `isLoading` - Muestra loading indicator
- `isOutlined` - Botón con borde (no sólido)
- `isFullWidth` - Ancho completo (default: true)
- `icon` - Ícono opcional
- `backgroundColor` - Color de fondo personalizado
- `textColor` - Color de texto personalizado
- `height` - Altura personalizada
- `fontSize` - Tamaño de fuente

---

### 2. **AppTextField** - Inputs personalizados

```dart
import 'package:blackgym_app/core/widgets/app_text_field.dart';

// TextField básico
AppTextField(
  label: 'Nombre',
  hint: 'Ingresa tu nombre',
  onChanged: (value) {},
)

// TextField con validación
AppTextField(
  label: 'Email',
  hint: 'tu@email.com',
  keyboardType: TextInputType.emailAddress,
  validator: (value) {
    if (value == null || !value.contains('@')) {
      return 'Email inválido';
    }
    return null;
  },
)

// TextField de contraseña
AppTextField(
  label: 'Contraseña',
  hint: 'Mínimo 6 caracteres',
  obscureText: true,
)

// TextField con íconos
AppTextField(
  label: 'Teléfono',
  prefixIcon: Icons.phone,
  suffixIcon: Icons.check,
  onSuffixIconTap: () {},
)

// TextField de búsqueda
AppSearchField(
  hint: 'Buscar productos...',
  onChanged: (value) {},
  onClear: () {},
)
```

**Propiedades:**
- `label` - Etiqueta del campo
- `hint` - Texto de ayuda
- `controller` - TextEditingController
- `validator` - Función de validación
- `onChanged` - Callback al cambiar valor
- `obscureText` - Para contraseñas
- `prefixIcon` / `suffixIcon` - Íconos
- `maxLines` - Número de líneas
- `enabled` / `readOnly` - Estados
- `errorText` / `helperText` - Mensajes

---

### 3. **AppCard** - Cards personalizadas

```dart
import 'package:blackgym_app/core/widgets/app_card.dart';

// Card básica con borde
AppCard(
  child: Text('Contenido'),
)

// Card con efecto glow
AppCard(
  withGlow: true,
  child: Text('Destacado'),
)

// Card clickeable
AppCard(
  onTap: () {},
  child: Text('Tap me'),
)

// Card de estadística
StatCard(
  value: '750',
  label: 'Calorías',
  icon: Icons.local_fire_department,
)

// Card de información
InfoCard(
  title: 'Mi Perfil',
  subtitle: 'Ver y editar información',
  icon: Icons.person,
  onTap: () {},
)

// Card expandible
ExpandableCard(
  title: 'Detalles',
  icon: Icons.info,
  child: Text('Contenido expandible'),
)
```

**Variantes:**
- `AppCard` - Card genérica
- `StatCard` - Card de estadística
- `InfoCard` - Card de información con flecha
- `ExpandableCard` - Card que se expande

---

### 4. **AppLoadingIndicator** - Indicadores de carga

```dart
import 'package:blackgym_app/core/widgets/loading_indicator.dart';

// Loading centrado
AppLoadingIndicator(
  message: 'Cargando...',
)

// Loading pequeño (inline)
AppLoadingIndicatorSmall()

// Overlay de loading (pantalla completa)
AppLoadingOverlay(
  message: 'Procesando...',
)

// Widget con estado de loading
AppLoadingWidget(
  isLoading: isLoading,
  loadingMessage: 'Cargando datos...',
  child: MiContenido(),
)

// Skeleton loading
AppShimmerLoading(
  width: 200,
  height: 20,
)

// Card skeleton
AppCardSkeleton()
```

**Variantes:**
- `AppLoadingIndicator` - Loading con mensaje
- `AppLoadingIndicatorSmall` - Loading pequeño
- `AppLoadingOverlay` - Overlay oscuro
- `AppLoadingWidget` - Condicional loading/content
- `AppShimmerLoading` - Skeleton effect
- `AppCardSkeleton` - Skeleton de card

---

### 5. **AppErrorView** - Vistas de error

```dart
import 'package:blackgym_app/core/widgets/error_view.dart';

// Error genérico
AppErrorView(
  title: 'Error',
  message: 'Algo salió mal',
  onRetry: () {},
)

// Error de red
AppNetworkErrorView(
  onRetry: () {},
)

// Error 404
AppNotFoundView(
  message: 'Producto no encontrado',
  onGoBack: () {},
)

// Error de permisos
AppPermissionErrorView(
  message: 'Necesitas permiso para acceder',
  onRequestPermission: () {},
)

// Snackbar de error
AppErrorSnackbar.show(
  context,
  message: 'Error al guardar',
  title: 'Error',
)

// Snackbar de éxito
AppSuccessSnackbar.show(
  context,
  message: 'Guardado exitosamente',
)
```

**Variantes:**
- `AppErrorView` - Error genérico
- `AppNetworkErrorView` - Sin conexión
- `AppNotFoundView` - 404
- `AppPermissionErrorView` - Sin permisos
- `AppErrorSnackbar` - Snackbar rojo
- `AppSuccessSnackbar` - Snackbar verde

---

### 6. **AppEmptyState** - Estados vacíos

```dart
import 'package:blackgym_app/core/widgets/empty_state.dart';

// Estado vacío genérico
AppEmptyState(
  title: 'Sin datos',
  message: 'No hay contenido para mostrar',
  icon: Icons.inbox,
  buttonText: 'Agregar',
  onAction: () {},
)

// Carrito vacío
AppEmptyCartState(
  onGoShopping: () {},
)

// Sin rutinas
AppEmptyRoutinesState(
  onCreateRoutine: () {},
)

// Sin progreso
AppEmptyProgressState(
  onAddProgress: () {},
)

// Sin órdenes
AppEmptyOrdersState(
  onGoShopping: () {},
)

// Sin resultados de búsqueda
AppEmptySearchState(
  searchQuery: 'proteína',
)

// Sin recomendaciones
AppEmptyRecommendationsState(
  onGenerate: () {},
)
```

**Variantes específicas:**
- `AppEmptyCartState` - Carrito vacío
- `AppEmptyRoutinesState` - Sin rutinas
- `AppEmptyProgressState` - Sin progreso
- `AppEmptyOrdersState` - Sin órdenes
- `AppEmptySearchState` - Sin resultados
- `AppEmptyRecommendationsState` - Sin recomendaciones

---

### 7. **AppAppBar** - AppBars personalizadas

```dart
import 'package:blackgym_app/core/widgets/app_app_bar.dart';

// AppBar básica
AppAppBar(
  title: 'Mi Pantalla',
  actions: [
    IconButton(
      icon: Icon(Icons.settings),
      onPressed: () {},
    ),
  ],
)

// AppBar con logo
AppLogoAppBar(
  actions: [
    IconButton(
      icon: Icon(Icons.notifications),
      onPressed: () {},
    ),
  ],
)

// AppBar con búsqueda
AppSearchAppBar(
  hint: 'Buscar productos...',
  onChanged: (value) {},
  onSubmitted: (value) {},
)

// AppBar con tabs
AppTabAppBar(
  title: 'Productos',
  tabs: [
    Tab(text: 'Todos'),
    Tab(text: 'Favoritos'),
  ],
)

// SliverAppBar
AppSliverAppBar(
  title: 'Detalle',
  expandedHeight: 200,
  flexibleSpace: FlexibleSpaceBar(
    background: Image.network('...'),
  ),
)
```

**Variantes:**
- `AppAppBar` - AppBar básica
- `AppLogoAppBar` - Con logo de Black Gym
- `AppSearchAppBar` - Con campo de búsqueda
- `AppTabAppBar` - Con tabs
- `AppSliverAppBar` - Sliver collapsible

---

## 🎨 Diseño

Todos los widgets siguen el sistema de diseño de Black Gym:

- **Colores:** Verde neón (#27C862) sobre negro
- **Tipografía:** Roboto
- **Bordes:** Redondeados con borde verde neón
- **Espaciados:** Consistentes con `AppSpacing`
- **Animaciones:** Suaves y rápidas

---

## 💡 Tips de Uso

### 1. **Consistencia**
Usa siempre estos widgets en lugar de los de Material Design para mantener consistencia.

### 2. **Composición**
Combina widgets para crear componentes más complejos:

```dart
AppCard(
  child: Column(
    children: [
      AppTextField(label: 'Nombre'),
      SizedBox(height: 16),
      AppButton(text: 'Guardar'),
    ],
  ),
)
```

### 3. **Estados**
Maneja estados correctamente:

```dart
// Loading
if (isLoading) {
  return AppLoadingIndicator();
}

// Error
if (hasError) {
  return AppErrorView(onRetry: _retry);
}

// Empty
if (items.isEmpty) {
  return AppEmptyState();
}

// Content
return ListView(...);
```

### 4. **Feedback**
Siempre da feedback al usuario:

```dart
try {
  await saveData();
  AppSuccessSnackbar.show(context, message: 'Guardado');
} catch (e) {
  AppErrorSnackbar.show(context, message: 'Error al guardar');
}
```

---

## 🔄 Actualizaciones

**Versión:** 1.0  
**Última actualización:** 11 de octubre de 2025  
**Widgets implementados:** 7 (todos los de la Fase 1.2)

---

## 📝 Próximos Widgets

En futuras fases se agregarán:
- `AppBottomSheet` - Bottom sheets personalizadas
- `AppDialog` - Diálogos personalizados
- `AppChip` - Chips de categorías
- `AppBadge` - Badges de notificaciones
- `AppDivider` - Divisores con estilo

---

**¡Usa estos widgets en toda la app para mantener consistencia! 🎨💪**
