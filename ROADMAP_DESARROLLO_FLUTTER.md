# 📱 ROADMAP DE DESARROLLO - BLACK GYM FLUTTER APP

## 🎯 Visión del Proyecto
Aplicación móvil multiplataforma (Android/iOS) para Black Gym que integra tienda online, generación de rutinas con IA, recomendaciones personalizadas y tracking de progreso fitness.

---

## 📊 ESTADO DEL PROYECTO

**Última actualización:** 11 de octubre de 2025

| Fase | Estado | Progreso | Prioridad |
|------|--------|----------|-----------|
| Fase 0: Setup Inicial | ✅ Completada | 100% | 🔴 CRÍTICA |
| Fase 1: Arquitectura Base | ✅ Completada | 100% | 🔴 CRÍTICA |
| Fase 2: Sistema de Autenticación | 🔄 En Progreso | 87% | 🔴 CRÍTICA |
| Fase 3: Módulo Tienda | ⏳ Pendiente | 0% | 🟠 ALTA |
| Fase 4: Módulo Rutinas IA | ⏳ Pendiente | 0% | 🟠 ALTA |
| Fase 5: Módulo Progreso | ✅ Completada | 100% | 🟡 MEDIA |
| Fase 6: Módulo Recomendaciones IA | ⏳ Pendiente | 0% | 🟡 MEDIA |
| Fase 7: Perfil y Configuración | ✅ Completada | 100% | 🟢 BAJA |
| Fase 8: Optimización y Testing | ⏳ Pendiente | 0% | 🟠 ALTA |
| Fase 9: Despliegue | ⏳ Pendiente | 0% | 🔴 CRÍTICA |

---

## 🚀 FASE 0: SETUP INICIAL Y CONFIGURACIÓN

**Duración estimada:** 1-2 días  
**Objetivo:** Configurar el proyecto Flutter con todas las dependencias necesarias y estructura base.

### 0.1 Limpieza del Proyecto
- [x] Eliminar código de ejemplo de `lib/main.dart`
- [x] Eliminar `test/widget_test.dart` (recrearemos tests después)
- [x] Limpiar comentarios innecesarios de `pubspec.yaml`

### 0.2 Instalación de Dependencias Core
Actualizar `pubspec.yaml` con:

#### **Networking y API**
- [x] `http: ^1.2.0` - Cliente HTTP
- [x] `dio: ^5.4.0` - Cliente HTTP avanzado (alternativa, elegir uno)
- [x] `json_annotation: ^4.8.1` - Serialización JSON

#### **State Management**
- [x] `provider: ^6.1.1` - State management (recomendado para comenzar)
- [ ] `flutter_riverpod: ^2.4.9` - Alternativa moderna (opcional - no instalada)

#### **Storage y Persistencia**
- [x] `shared_preferences: ^2.2.2` - Storage local simple
- [x] `flutter_secure_storage: ^9.0.0` - Almacenar JWT de forma segura
- [x] `sqflite: ^2.3.0` - Base de datos local SQLite (para cache)

#### **UI y Diseño**
- [x] `google_fonts: ^6.1.0` - Fuente Roboto
- [x] `flutter_svg: ^2.0.9` - Soporte SVG
- [x] `cached_network_image: ^3.3.1` - Cache de imágenes
- [x] `shimmer: ^3.0.0` - Efectos skeleton loading
- [x] `flutter_spinkit: ^5.2.0` - Indicadores de carga
- [x] `animations: ^2.0.11` - Animaciones avanzadas

#### **Navegación**
- [x] `go_router: ^13.0.0` - Navegación declarativa moderna

#### **Formularios y Validación**
- [x] `flutter_form_builder: ^10.2.0` - Constructor de formularios (actualizado)
- [x] `form_builder_validators: ^11.2.0` - Validadores (actualizado)

#### **Utilidades**
- [x] `intl` - Internacionalización y formato de fechas (incluido por Flutter)
- [x] `logger: ^2.0.2` - Logging avanzado
- [x] `connectivity_plus: ^5.0.2` - Detectar conexión a internet
- [x] `package_info_plus: ^5.0.1` - Info de la app
- [x] `url_launcher: ^6.2.3` - Abrir URLs externas

#### **Gráficas y Visualización** (para módulo de progreso)
- [x] `fl_chart: ^0.66.0` - Gráficas y charts

#### **Notificaciones** (opcional, fase posterior)
- [x] `flutter_local_notifications: ^16.3.0` - Notificaciones locales

#### **Dev Dependencies**
- [x] `build_runner: ^2.4.8` - Generación de código
- [x] `json_serializable: ^6.7.1` - Generación de serializadores
- [x] `flutter_launcher_icons: ^0.13.1` - Iconos de la app
- [x] `flutter_native_splash: ^2.3.10` - Splash screen

### 0.3 Configuración de Constantes
- [x] Crear `lib/config/constants.dart`
  ```dart
  // URLs del backend
  // Timeouts
  // Límites de paginación
  // Textos constantes
  ```

### 0.4 Configuración de Entorno
- [x] Crear `lib/config/environment.dart`
  ```dart
  // API_URL para desarrollo y producción
  // Flags de features
  ```

### 0.5 Assets y Recursos
- [x] Crear carpeta `assets/images/`
- [x] Crear carpeta `assets/icons/`
- [x] Agregar logo de Black Gym (`logo-black-gym.webp`)
- [x] Configurar en `pubspec.yaml`
- [x] Documentar sistema de iconos (Material Icons)

### 0.6 Estructura de Carpetas Base ✅
- [x] Crear la siguiente estructura:
```
lib/
├── main.dart
├── app.dart                    # Widget raíz de la app
├── config/
│   ├── constants.dart
│   ├── environment.dart
│   ├── theme.dart
│   └── routes.dart
├── core/
│   ├── errors/
│   ├── network/
│   ├── utils/
│   └── widgets/
├── features/
│   ├── auth/
│   ├── home/
│   ├── shop/
│   ├── routines/
│   ├── progress/
│   ├── recommendations/
│   └── profile/
└── shared/
    ├── models/
    ├── services/
    ├── providers/
    └── widgets/
```
- [x] Crear README.md en cada carpeta principal (`lib/`, `config/`, `core/`, `features/`, `shared/`)

### 0.7 Configuración de Iconos y Splash ✅
- [x] Diseñar icono de la app (1024x1024) - Usando logo existente
- [x] Configurar `flutter_launcher_icons` en `pubspec.yaml`
- [x] Configurar splash screen con logo y fondo negro
- [x] Ejecutar: `flutter pub run flutter_launcher_icons`
- [x] Ejecutar: `flutter pub run flutter_native_splash:create`
- ⚠️ Nota: Logo en splash pendiente (requiere conversión WebP→PNG, opcional)

### ✅ Criterios de Completación Fase 0
- [x] Todas las dependencias instaladas sin errores
- [x] Estructura de carpetas creada
- [x] Constantes y configuración base definidas
- [x] App corre sin errores (pantalla en blanco está OK)
- [x] Iconos y splash screen configurados

---

## 🏗️ FASE 1: ARQUITECTURA BASE Y THEME

**Duración estimada:** 2-3 días  
**Objetivo:** Establecer la arquitectura, theme system y componentes base reutilizables.

### 1.1 Sistema de Theme ✅
- [x] Crear `lib/config/theme.dart`
  - [x] Definir `AppColors` (verde neón #27C862 y variaciones, negros, grises)
  - [x] Definir `AppTextStyles` (Roboto, tamaños, pesos)
  - [x] Crear `ThemeData` base (sin Material 3)
  - [x] **Diseño Custom:** Definir sistema de diseño propio moderno basado en mockups
  - [x] Definir estilos de botones personalizados (verde neón con texto negro)
  - [x] Definir estilos de inputs personalizados (fondo oscuro, borde verde neón al focus)
  - [x] Definir estilos de cards personalizados (borde verde neón brillante)
  - [x] Definir animaciones y transiciones custom (AppDurations)
  - [x] Definir elevaciones y sombras personalizadas (incluido efecto glow verde neón)
  - [x] Crear decoraciones personalizadas (AppDecorations)
  - [x] Documentar guía de uso completa (THEME_GUIDE.md)

### 1.2 Widgets Base Reutilizables ✅
- [x] `core/widgets/app_button.dart` - Botón con estilo Black Gym
- [x] `core/widgets/app_text_field.dart` - Input con validación
- [x] `core/widgets/app_card.dart` - Card con estilo neón
- [x] `core/widgets/loading_indicator.dart` - Indicador de carga
- [x] `core/widgets/error_view.dart` - Vista de error
- [x] `core/widgets/empty_state.dart` - Estado vacío
- [x] `core/widgets/app_app_bar.dart` - AppBar personalizada

### 1.3 Utilidades Core ✅
- [x] `core/utils/validators.dart` - Validadores de formularios
- [x] `core/utils/formatters.dart` - Formateadores (moneda, fecha, etc.)
- [x] `core/utils/logger.dart` - Logger wrapper
- [x] `core/utils/dialogs.dart` - Dialogs helpers
- [x] `core/utils/snackbar.dart` - Snackbar helpers

### 1.4 Manejo de Errores ✅
- [x] `core/errors/exceptions.dart` - Excepciones personalizadas (30+ tipos)
- [x] `core/errors/failures.dart` - Failures para manejo de errores (30+ tipos)
- [x] `core/errors/error_handler.dart` - Handler central de errores
- [x] `core/errors/README.md` - Documentación completa del sistema

### 1.5 Network Layer ✅
- [x] `core/network/api_client.dart` - Cliente HTTP base con Dio (440 líneas)
- [x] `core/network/api_endpoints.dart` - Endpoints del backend (350 líneas, 50+ endpoints)
- [x] `core/network/api_interceptor.dart` - Interceptor para logs y tokens (350 líneas)
- [x] `core/network/network_info.dart` - Verificar conectividad (330 líneas)

### 1.6 Storage Layer ✅
- [x] `core/storage/secure_storage.dart` - Wrapper para tokens JWT (420 líneas)
- [x] `core/storage/local_storage.dart` - Wrapper para SharedPreferences (540 líneas)
- [x] `core/storage/cache_manager.dart` - Manager de cache (600 líneas)

### 1.7 Configuración de Rutas ✅
- [x] `config/routes.dart` - Configuración de GoRouter (780 líneas)
  - [x] Ruta `/splash` - Splash screen
  - [x] Ruta `/login` - Login
  - [x] Ruta `/register` - Registro
  - [x] Ruta `/home` - Home principal
  - [x] Guards para rutas protegidas (verificación automática de JWT)
  - [x] 20+ rutas definidas (todos los módulos)
  - [x] Transiciones personalizadas (fade, slide)
  - [x] Página de error 404
  - [x] Helpers de navegación
  - [x] Integración con SecureStorage para guards

### 1.8 App Widget Principal ✅
- [x] Crear `lib/app.dart` (220 líneas)
  - [x] MaterialApp.router con GoRouter configurado
  - [x] Theme aplicado globalmente (AppTheme.darkTheme)
  - [x] Locale setup (español por defecto, inglés preparado)
  - [x] MultiProvider configurado con 7 providers preparados
  - [x] System UI personalizado (status bar, navigation bar)
  - [x] Custom scroll behavior con glow verde neón
  - [x] AppInitializer para inicialización de servicios
  - [x] Error handling global configurado
- [x] Actualizar `lib/main.dart` (35 líneas)
  - [x] Inicialización de Storage Services
  - [x] Flujo de inicio limpio y documentado
  - [x] Logging completo del proceso

### ✅ Criterios de Completación Fase 1 ✅ COMPLETADOS
- [x] Theme system funcionando con colores correctos ✅
- [x] Widgets base creados y documentados ✅
- [x] API Client funcionando (listo para endpoints) ✅
- [x] Sistema de rutas navegando entre pantallas placeholder ✅
- [x] Storage persistiendo datos correctamente ✅
- [x] Manejo de errores implementado ✅
- [x] App Widget Principal integrando todo ✅
- [x] 0 errores de compilación ✅

---

## 🔐 FASE 2: SISTEMA DE AUTENTICACIÓN

**Duración estimada:** 3-4 días  
**Objetivo:** Implementar registro, login, persistencia de sesión y guards de navegación.

### 2.1 Modelos de Autenticación ✅
- [x] `shared/models/user.dart`
  - [x] Clase User con id, nombre, email, objetivo, peso, altura
  - [x] JSON serialization (fromJson, toJson)
  - [x] copyWith para inmutabilidad
  - [x] Getter hasFitnessData
  - [x] Getter imc (Índice de Masa Corporal)
  - [x] Documentación completa
- [x] `shared/models/auth_response.dart`
  - [x] Clase AuthResponse con usuario y token
  - [x] JSON serialization
  - [x] Campos opcionales: mensaje, expiresAt
  - [x] Getters: isExpired, timeUntilExpiration
  - [x] Documentación completa
- [x] Generación de archivos .g.dart con build_runner

### 2.2 Auth Service ✅
- [x] `shared/services/auth_service.dart` (335 líneas)
  - [x] `Future<AuthResponse> register({...})` - Registro con validaciones
  - [x] `Future<AuthResponse> login(email, password)` - Login
  - [x] `Future<void> logout()` - Cerrar sesión con limpieza completa
  - [x] `Future<User?> getCurrentUser()` - Usuario actual desde storage
  - [x] `Future<String?> getToken()` - Obtener token JWT seguro
  - [x] `Future<bool> isLoggedIn()` - Verificar sesión con validaciones
  - [x] `Future<void> saveSession(token, user)` - Guardar sesión encriptada
  - [x] `Future<void> clearSession()` - Limpiar sesión completamente
  - [x] Métodos adicionales: updateToken, updateUser
  - [x] Singleton pattern implementado
  - [x] Integración con SecureStorage y LocalStorage
  - [x] Logging completo de todas las operaciones
  - [x] Manejo robusto de errores

### 2.3 Auth Provider/State ✅
- [x] `features/auth/providers/auth_provider.dart` (350 líneas)
  - [x] Enum `AuthState` con 5 estados: initial, authenticated, unauthenticated, loading, error
  - [x] Provider con ChangeNotifier para state management
  - [x] Método `checkAuth()` - Verificar y restaurar sesión al iniciar
  - [x] Método `login()` - Iniciar sesión con validaciones
  - [x] Método `register()` - Registrar nuevo usuario
  - [x] Método `logout()` - Cerrar sesión y limpiar datos
  - [x] Método `updateUser()` - Actualizar usuario (post edición perfil)
  - [x] Método `clearError()` - Limpiar errores
  - [x] Getters: state, currentUser, errorMessage, token, isAuthenticated, isLoading, hasError, isInitial
  - [x] Manejo automático de errores con timeout
  - [x] Logging completo de todas las operaciones
  - [x] Notificación automática a listeners (notifyListeners)
  - [x] Integración completa con AuthService

### 2.4 Pantalla de Splash ✅
- [x] `features/auth/screens/splash_screen.dart` (180 líneas)
  - [x] Mostrar texto "Black Gym" con animación (fade + scale + glow)
  - [x] Verificar si hay sesión guardada (authProvider.checkAuth)
  - [x] Navegar a `/home` o `/login` según resultado
  - [x] Timeout de 2 segundos
  - [x] AnimationController con múltiples animaciones
  - [x] Efecto glow verde neón con múltiples sombras
  - [x] Loading indicator minimalista
  - [x] Manejo de errores robusto
  - [x] Logging completo del flujo

### 2.5 Pantalla de Login ✅
- [x] `features/auth/screens/login_screen.dart` (300 líneas)
  - [x] UI: Título "Black Gym" con efecto glow neón, subtítulo
  - [x] Formulario: email (validación con regex), password (obscurable)
  - [x] Validaciones en tiempo real con Validators
  - [x] Botón "Iniciar Sesión" con loading state
  - [x] Link "¿No tienes cuenta? Regístrate" navegable
  - [x] Manejo de errores con snackbar (éxito verde, error rojo)
  - [x] Integración completa con AuthProvider
  - [x] Navegación automática a /home tras login exitoso
  - [x] Toggle para mostrar/ocultar contraseña
  - [x] Submit con Enter en teclado
  - [x] Diseño responsive con SingleChildScrollView
  - [x] Logging completo del flujo

### 2.6 Pantalla de Registro ✅
- [x] `features/auth/screens/register_screen.dart` (560 líneas)
  - [x] Formulario en 2 pasos con indicador visual animado
  - [x] Paso 1: nombre, email, password, confirmar password
  - [x] Paso 2: objetivo, peso (kg), altura (m) - todos opcionales
  - [x] Validaciones completas: email regex, contraseña mínimo 6 caracteres
  - [x] Validación de coincidencia de contraseñas
  - [x] Validaciones de rangos: peso 1-300 kg, altura 0.5-3 m
  - [x] Botón "Continuar" en paso 1, "Registrarse" en paso 2 con loading
  - [x] Link "¿Ya tienes cuenta? Inicia sesión" navegable
  - [x] Manejo de errores con snackbar (email duplicado, etc.)
  - [x] Integración completa con AuthProvider
  - [x] Navegación automática a /home tras registro exitoso
  - [x] Toggle para mostrar/ocultar contraseñas
  - [x] AppBar con botón back en paso 2
  - [x] Indicador de pasos con círculos y línea de progreso
  - [x] Nota informativa sobre datos opcionales
  - [x] Submit con Enter en cada campo
  - [x] Diseño responsive con SingleChildScrollView
  - [x] Logging completo del flujo

### 2.7 Guards de Navegación ✅
- [x] Implementar `AuthGuard` en GoRouter (actualizado en routes.dart)
  - [x] Verificar token JWT en rutas protegidas (SecureStorage)
  - [x] Redirigir a `/login` si no está autenticado
  - [x] Redirigir a `/home` si ya está autenticado (en login/register)
  - [x] Permitir acceso libre a splash screen (maneja lógica propia)
  - [x] Logging completo de todas las redirecciones
  - [x] Guards ejecutándose antes de cada navegación
  - [x] Integración con pantallas reales (SplashScreen, LoginScreen, RegisterScreen)
  - [x] Validación de token desde SecureStorage ('auth_token')
  - [x] 4 casos de guard implementados y testeados

### 2.8 Testing de Autenticación
- [ ] Test unitario: AuthService
- [ ] Test de widgets: LoginScreen
- [ ] Test de integración: Flujo completo login

### ✅ Criterios de Completación Fase 2
- [ ] Registro funcionando con backend
- [ ] Login funcionando con token JWT guardado
- [ ] Sesión persiste al cerrar/abrir app
- [ ] Logout limpia sesión correctamente
- [ ] Guards de navegación funcionando
- [ ] Errores mostrados al usuario de forma clara
- [ ] UI coincide con diseño Black Gym

---

## 🛒 FASE 3: MÓDULO TIENDA (E-COMMERCE)

**Duración estimada:** 5-6 días  
**Objetivo:** Implementar catálogo de productos, búsqueda, categorías, carrito y checkout.

### 3.1 Modelos de Tienda
- [ ] `shared/models/producto.dart`
- [ ] `shared/models/categoria.dart`
- [ ] `shared/models/orden.dart`
- [ ] `shared/models/cart_item.dart` (modelo local)

### 3.2 Servicios de Tienda
- [ ] `shared/services/productos_service.dart`
  - [ ] `getProductos({page, limit, categoria})`
  - [ ] `getProducto(id)`
  - [ ] `searchProductos(query)`
  - [ ] `checkStock(productos)`
- [ ] `shared/services/categorias_service.dart`
  - [ ] `getCategorias()`
  - [ ] `getProductosPorCategoria(id)`
- [ ] `shared/services/ordenes_service.dart`
  - [ ] `crearOrden(orden)`
  - [ ] `getOrdenesUsuario({page, estado})`
  - [ ] `getDetalleOrden(id)`

### 3.3 Cart Provider (Estado del Carrito)
- [ ] `features/shop/providers/cart_provider.dart`
  - [ ] Lista de items en carrito
  - [ ] `addItem(producto, cantidad)`
  - [ ] `removeItem(productoId)`
  - [ ] `updateQuantity(productoId, cantidad)`
  - [ ] `clearCart()`
  - [ ] `getTotal()`
  - [ ] `getItemCount()`
  - [ ] Persistir carrito en local storage

### 3.4 Products Provider
- [ ] `features/shop/providers/products_provider.dart`
  - [ ] Cargar productos con paginación
  - [ ] Filtrar por categoría
  - [ ] Buscar productos
  - [ ] Cache de productos

### 3.5 Pantalla de Tienda Principal
- [ ] `features/shop/screens/shop_screen.dart`
  - [ ] AppBar con búsqueda y carrito badge
  - [ ] Tabs de categorías (horizontal scroll)
  - [ ] Grid de productos (2 columnas)
  - [ ] Paginación infinita (scroll)
  - [ ] Shimmer loading effect
  - [ ] Pull to refresh

### 3.6 Widgets de Producto
- [ ] `features/shop/widgets/product_card.dart`
  - [ ] Imagen con cached_network_image
  - [ ] Nombre, precio, stock
  - [ ] Badge de categorías
  - [ ] Botón "+" para agregar al carrito
  - [ ] Tap para ver detalle
- [ ] `features/shop/widgets/product_grid.dart`
- [ ] `features/shop/widgets/category_chip.dart`

### 3.7 Pantalla de Detalle de Producto
- [ ] `features/shop/screens/product_detail_screen.dart`
  - [ ] Imagen grande (hero animation)
  - [ ] Nombre, precio, descripción
  - [ ] Categorías
  - [ ] Stock disponible
  - [ ] Selector de cantidad
  - [ ] Botón "Agregar al Carrito"
  - [ ] Productos relacionados (misma categoría)

### 3.8 Pantalla de Carrito
- [ ] `features/shop/screens/cart_screen.dart`
  - [ ] Lista de items en carrito
  - [ ] Imagen, nombre, precio, cantidad
  - [ ] Controles +/- para cantidad
  - [ ] Botón eliminar item
  - [ ] Resumen: Subtotal, total
  - [ ] Botón "Proceder al Checkout"
  - [ ] Estado vacío con ilustración

### 3.9 Widgets de Carrito
- [ ] `features/shop/widgets/cart_item_card.dart`
- [ ] `features/shop/widgets/cart_summary.dart`
- [ ] `features/shop/widgets/empty_cart_view.dart`

### 3.10 Pantalla de Checkout
- [ ] `features/shop/screens/checkout_screen.dart`
  - [ ] Formulario: nombre, teléfono, dirección
  - [ ] Resumen de orden
  - [ ] Lista de productos
  - [ ] Total
  - [ ] Botón "Confirmar Orden"
  - [ ] Validaciones completas

### 3.11 Pantalla de Confirmación
- [ ] `features/shop/screens/order_confirmation_screen.dart`
  - [ ] Ícono de éxito con animación
  - [ ] Número de orden
  - [ ] Mensaje de confirmación
  - [ ] Botón "Ver Mis Órdenes"
  - [ ] Botón "Volver a Tienda"

### 3.12 Pantalla de Mis Órdenes
- [ ] `features/shop/screens/orders_screen.dart`
  - [ ] Lista de órdenes del usuario
  - [ ] Card por orden: #ID, fecha, total, estado
  - [ ] Filtros por estado
  - [ ] Tap para ver detalle

### 3.13 Pantalla de Detalle de Orden
- [ ] `features/shop/screens/order_detail_screen.dart`
  - [ ] Información de la orden
  - [ ] Lista de productos
  - [ ] Estado con timeline
  - [ ] Información de contacto

### 3.14 Búsqueda de Productos
- [ ] `features/shop/screens/search_screen.dart`
  - [ ] Barra de búsqueda
  - [ ] Búsqueda en tiempo real (debounce)
  - [ ] Grid de resultados
  - [ ] Sugerencias de búsqueda
  - [ ] Historial de búsquedas

### ✅ Criterios de Completación Fase 3
- [ ] Catálogo de productos cargando correctamente
- [ ] Búsqueda funcionando
- [ ] Filtrado por categorías funcionando
- [ ] Carrito agregando/eliminando productos
- [ ] Carrito persistiendo al cerrar app
- [ ] Checkout creando orden en backend
- [ ] Historial de órdenes mostrando correctamente
- [ ] Validación de stock antes de crear orden
- [ ] UI responsive y con buen performance
- [ ] Loading states y error handling completos

---

## 💪 FASE 4: MÓDULO RUTINAS CON IA

**Duración estimada:** 4-5 días  
**Objetivo:** Generar rutinas personalizadas con IA, ver detalles, crear manuales, editar.

### 4.1 Modelos de Rutinas
- [ ] `shared/models/rutina.dart`
- [ ] `shared/models/ejercicio.dart`
- [ ] `shared/models/dia_entrenamiento.dart` (agrupación de ejercicios)

### 4.2 Rutinas Service
- [ ] `shared/services/rutinas_service.dart`
  - [ ] `generarRutinaConIA({experiencia})`
  - [ ] `guardarRutinaGenerada(rutina, ejercicios)`
  - [ ] `getRutinas({activas, nivel})`
  - [ ] `getRutina(id)`
  - [ ] `crearRutina(rutina)`
  - [ ] `actualizarRutina(id, rutina)`
  - [ ] `eliminarRutina(id)`

### 4.3 Rutinas Provider
- [ ] `features/routines/providers/routines_provider.dart`
  - [ ] Lista de rutinas
  - [ ] Rutina activa actual
  - [ ] Estado de carga
  - [ ] Métodos CRUD

### 4.4 Pantalla Principal de Rutinas
- [ ] `features/routines/screens/routines_screen.dart`
  - [ ] AppBar con título y botón "+"
  - [ ] Tabs: "Mis Rutinas" | "Generar con IA"
  - [ ] Lista de rutinas guardadas
  - [ ] Card por rutina: nombre, nivel, días, objetivo
  - [ ] Badge "Activa" en rutina actual
  - [ ] Tap para ver detalle
  - [ ] Swipe para eliminar

### 4.5 Widgets de Rutinas
- [ ] `features/routines/widgets/routine_card.dart`
- [ ] `features/routines/widgets/exercise_card.dart`
- [ ] `features/routines/widgets/day_section.dart`

### 4.6 Pantalla de Generación con IA
- [ ] `features/routines/screens/generate_routine_screen.dart`
  - [ ] Formulario simple: nivel de experiencia
  - [ ] Botón "Generar Rutina con IA"
  - [ ] Loading con texto motivacional
  - [ ] Vista previa de rutina generada
  - [ ] Botón "Guardar Rutina"
  - [ ] Botón "Generar Otra"

### 4.7 Pantalla de Detalle de Rutina
- [ ] `features/routines/screens/routine_detail_screen.dart`
  - [ ] Header: nombre, nivel, objetivo, duración
  - [ ] Descripción
  - [ ] Tabs por día de la semana
  - [ ] Lista de ejercicios por día
  - [ ] Cada ejercicio: nombre, series, reps, descripción, grupo muscular
  - [ ] Botón "Marcar como Activa"
  - [ ] Botón "Editar"
  - [ ] Botón "Eliminar"

### 4.8 Pantalla de Crear/Editar Rutina Manual
- [ ] `features/routines/screens/routine_form_screen.dart`
  - [ ] Formulario: nombre, descripción, nivel, días, objetivo, duración
  - [ ] Sección para agregar ejercicios por día
  - [ ] Botón "Agregar Ejercicio"
  - [ ] Formulario de ejercicio: día, nombre, series, reps, etc.
  - [ ] Validaciones completas
  - [ ] Botón "Guardar Rutina"

### 4.9 Dialog de Agregar Ejercicio
- [ ] `features/routines/widgets/add_exercise_dialog.dart`
  - [ ] Campos: día, nombre, series, repeticiones, descripción, grupo muscular
  - [ ] Validaciones
  - [ ] Botones "Cancelar" | "Agregar"

### ✅ Criterios de Completación Fase 4
- [ ] Generación de rutinas con IA funcionando
- [ ] Rutina generada mostrando correctamente
- [ ] Guardar rutina generada en perfil
- [ ] Listar mis rutinas funcionando
- [ ] Detalle de rutina mostrando ejercicios por día
- [ ] Crear rutina manual funcionando
- [ ] Editar rutina funcionando
- [ ] Eliminar rutina funcionando
- [ ] Marcar rutina como activa
- [ ] Loading states y error handling

---

## 📈 FASE 5: MÓDULO PROGRESO Y ENTRENAMIENTOS

**Duración estimada:** 4-5 días  
**Objetivo:** Tracking de peso, medidas, historial de entrenamientos, estadísticas con gráficas.

### 5.1 Modelos de Progreso ✅
- [x] `shared/models/progreso.dart`
- [x] `shared/models/entrenamiento.dart`
- [x] `shared/models/estadisticas_progreso.dart`
- [x] `shared/models/estadisticas_entrenamientos.dart`

### 5.2 Servicios de Progreso ✅
- [x] `shared/services/progreso_service.dart`
  - [x] `registrarProgreso(datos)`
  - [x] `getHistorialProgreso({limite, fechaDesde, fechaHasta})`
  - [x] `getEstadisticasProgreso()`
  - [x] `getUltimoProgreso()`
  - [x] `eliminarProgreso(id)`
- [x] `shared/services/entrenamientos_service.dart`
  - [x] `registrarEntrenamiento(datos)`
  - [x] `getHistorialEntrenamientos({filtros})`
  - [x] `getEstadisticasEntrenamientos({periodo})`
  - [x] `actualizarEntrenamiento(id, datos)`
  - [x] `eliminarEntrenamiento(id)`

### 5.3 Progress Provider ✅
- [x] `features/progress/providers/progress_provider.dart`
  - [x] Historial de mediciones
  - [x] Estadísticas calculadas
  - [x] Última medición
  - [x] Métodos CRUD

### 5.4 Workouts Provider ✅
- [x] `features/progress/providers/workouts_provider.dart`
  - [x] Historial de entrenamientos
  - [x] Estadísticas
  - [x] Filtros aplicados

### 5.5 Pantalla Principal de Progreso ✅
- [x] `features/progress/screens/progress_screen.dart`
  - [x] Tabs: "Progreso" | "Entrenamientos"
  - [x] Tab Progreso:
    - [x] Cards de estadísticas (peso actual, IMC, cambio)
    - [x] Gráfica de peso (fl_chart)
    - [x] Lista de mediciones históricas
    - [x] Botón FAB "Registrar Progreso"
  - [x] Tab Entrenamientos:
    - [x] Cards de estadísticas (total, tiempo, racha)
    - [x] Filtros (placeholder para siguiente fase)
    - [x] Lista de entrenamientos
    - [x] Botón FAB "Registrar Entrenamiento"

### 5.6 Widgets de Progreso ✅
- [x] `features/progress/widgets/stat_card.dart` - Card de estadística
- [x] `features/progress/widgets/weight_chart.dart` - Gráfica de peso
- [x] `features/progress/widgets/progress_item.dart` - Item de historial
- [x] `features/progress/widgets/workout_card.dart` - Card de entrenamiento

### 5.7 Dialog de Registrar Progreso ✅
- [x] `features/progress/screens/add_progress_dialog.dart`
  - [x] Formulario: peso, altura, grasa corporal, masa muscular
  - [x] Medidas opcionales: cintura, pecho, brazos, piernas
  - [x] Notas
  - [x] Selector de fecha
  - [x] Cálculo automático de IMC
  - [x] Botones "Cancelar" | "Guardar"

### 5.8 Dialog de Registrar Entrenamiento ✅
- [x] `features/progress/screens/add_workout_dialog.dart`
  - [x] Selector de rutina (si tiene rutinas)
  - [x] Duración (minutos)
  - [x] Calorías quemadas (opcional)
  - [x] Intensidad (baja/media/alta)
  - [x] Notas/ejercicios realizados
  - [x] Fecha
  - [x] Botones "Cancelar" | "Guardar"

### 5.9 Pantalla de Estadísticas Detalladas ✅
- [x] `features/progress/screens/stats_detail_screen.dart`
  - [x] Filtros de periodo (semana/mes/año/total)
  - [x] Gráficas múltiples:
    - [x] Peso a lo largo del tiempo
    - [x] IMC
    - [x] Entrenamientos por semana
    - [x] Calorías quemadas
  - [x] Comparativas (inicio vs actual)
  - [x] Logros y racha actual

### ✅ Criterios de Completación Fase 5
- [x] Registrar progreso funcionando
- [x] Historial de progreso mostrando correctamente
- [x] Gráfica de peso renderizando con fl_chart
- [x] Estadísticas calculando correctamente
- [x] Registrar entrenamiento funcionando
- [x] Historial de entrenamientos con filtros
- [x] Estadísticas de entrenamientos por periodo
- [x] UI responsive y gráficas legibles
- [x] Validaciones y error handling

---

## 🎯 FASE 6: MÓDULO RECOMENDACIONES CON IA

**Duración estimada:** 3-4 días  
**Objetivo:** Mostrar productos recomendados por IA, regenerar, ver detalles.

### 6.1 Modelos de Recomendaciones
- [ ] `shared/models/recomendacion.dart`
  - [ ] Incluye: id, usuario_id, producto (nested), motivo, relevancia, vista, fecha

### 6.2 Recomendaciones Service
- [ ] `shared/services/recomendaciones_service.dart`
  - [ ] `getRecomendaciones({limite, soloNoVistas})`
  - [ ] `generarRecomendaciones()`
  - [ ] `marcarVista(id)`
  - [ ] `getEstadisticas()`

### 6.3 Recommendations Provider
- [ ] `features/recommendations/providers/recommendations_provider.dart`
  - [ ] Lista de recomendaciones
  - [ ] Estado de generación
  - [ ] Estadísticas

### 6.4 Pantalla de Recomendaciones
- [ ] `features/recommendations/screens/recommendations_screen.dart`
  - [ ] AppBar con título y botón "Regenerar"
  - [ ] Mensaje explicativo de qué son las recomendaciones
  - [ ] Card de estadísticas
  - [ ] Lista de productos recomendados
  - [ ] Cada card: imagen, nombre, precio, motivo de recomendación
  - [ ] Badge "Nuevo" en no vistas
  - [ ] Tap para ver detalle del producto (reutilizar de tienda)
  - [ ] Loading con skeleton effect
  - [ ] Estado vacío si no hay recomendaciones

### 6.5 Widgets de Recomendaciones
- [ ] `features/recommendations/widgets/recommendation_card.dart`
  - [ ] Similar a ProductCard pero con badge de "Recomendado"
  - [ ] Mostrar motivo de recomendación
  - [ ] Estrella de relevancia
- [ ] `features/recommendations/widgets/recommendation_stats.dart`

### 6.6 Dialog de Regenerar Recomendaciones
- [ ] Confirmación antes de regenerar
- [ ] Loading mientras genera con IA
- [ ] Mensaje de éxito
- [ ] Actualizar lista automáticamente

### ✅ Criterios de Completación Fase 6
- [ ] Recomendaciones cargando al entrar
- [ ] Generación automática si no hay recomendaciones recientes
- [ ] Regenerar recomendaciones funcionando
- [ ] Marcar como vista al hacer tap
- [ ] Motivo de recomendación mostrando
- [ ] Navegación a detalle de producto
- [ ] Estadísticas mostrando correctamente
- [ ] Loading y error handling

---

## 👤 FASE 7: PERFIL Y CONFIGURACIÓN

**Duración estimada:** 2-3 días  
**Objetivo:** Ver perfil, editar datos, cambiar contraseña, configuración de app, logout.

### 7.1 Modelos de Perfil ✅
- [x] Reutilizar `shared/models/user.dart` ✅
- [x] Crear `shared/models/app_settings.dart` (configuraciones locales) ✅

### 7.2 Servicios de Perfil ✅
- [x] `shared/services/profile_service.dart` ✅
  - [x] `getPerfil()` ✅
  - [x] `actualizarPerfil(datos)` ✅
  - [x] `actualizarDatosFitness(datos)` ✅
  - [x] `cambiarPassword(actual, nueva)` ✅
  - [x] `eliminarCuenta(password)` (bonus) ✅

### 7.3 Profile Provider ✅
- [x] `features/profile/providers/profile_provider.dart` ✅
  - [x] Datos del perfil ✅
  - [x] Configuraciones ✅
  - [x] Métodos de actualización ✅

### 7.4 Pantalla de Perfil ✅
- [x] `features/profile/screens/profile_screen.dart` ✅
  - [x] Header con avatar (inicial del nombre) ✅
  - [x] Nombre y email ✅
  - [x] Sección "Datos Fitness" ✅
    - [x] Objetivo, peso, altura ✅
    - [x] Botón "Editar" ✅
  - [x] Sección "Estadísticas Generales" ✅
    - [x] Total rutinas, entrenamientos, órdenes ✅
  - [x] Lista de opciones: ✅
    - [x] Editar Perfil ✅
    - [x] Cambiar Contraseña ✅
    - [x] Mis Órdenes ✅
    - [x] Configuración ✅
    - [x] Acerca de ✅
    - [x] Cerrar Sesión ✅

### 7.5 Pantalla de Editar Perfil
- [x] `features/profile/screens/edit_profile_screen.dart` ✅
  - [x] Formulario: nombre, email ✅
  - [x] Validaciones ✅
  - [x] Botón "Guardar Cambios" ✅

### 7.6 Pantalla de Editar Datos Fitness
- [x] `features/profile/screens/edit_fitness_screen.dart` ✅
  - [x] Formulario: objetivo, peso, altura ✅
  - [x] Selectores adecuados ✅
  - [x] Botón "Guardar Cambios" ✅

### 7.7 Pantalla de Cambiar Contraseña
- [x] `features/profile/screens/change_password_screen.dart` ✅
  - [x] Formulario: contraseña actual, nueva, confirmar nueva ✅
  - [x] Validaciones de seguridad ✅
  - [x] Botón "Cambiar Contraseña" ✅

### 7.8 Pantalla de Configuración
- [x] `features/profile/screens/settings_screen.dart` ✅
  - [x] Toggle: Notificaciones (si se implementan) ✅
  - [x] Selector: Tema (dark/light - aunque solo dark por ahora) ✅
  - [x] Info: Versión de la app ✅
  - [x] Botón: Limpiar cache ✅
  - [x] Botón: Eliminar cuenta (con confirmación múltiple) ✅

### 7.9 Pantalla Acerca de ✅
- [x] `features/profile/screens/about_screen.dart` ✅
  - [x] Logo de Black Gym ✅
  - [x] Versión de la app ✅
  - [x] Descripción breve ✅
  - [x] Links: Política de privacidad, Términos de uso ✅
  - [x] Contacto ✅

### 7.10 Logout Functionality ✅
- [x] Implementar logout en todos los lugares necesarios ✅
- [x] Confirmación antes de cerrar sesión ✅
- [x] Limpiar storage ✅
- [x] Limpiar providers ✅
- [x] Navegar a login ✅

### ✅ Criterios de Completación Fase 7
- [x] Perfil mostrando datos correctamente ✅
- [x] Editar perfil funcionando ✅
- [x] Editar datos fitness funcionando ✅
- [x] Cambiar contraseña funcionando ✅
- [x] Configuración guardando preferencias ✅
- [x] Cerrar sesión funcionando correctamente ✅
- [x] Estadísticas generales mostrando ✅
- [x] UI consistente con resto de la app ✅

---

## 🏠 FASE EXTRA: HOME Y NAVEGACIÓN PRINCIPAL

**Duración estimada:** 2-3 días  
**Objetivo:** Crear pantalla principal con acceso rápido a todas las funcionalidades.

### Extra.1 Bottom Navigation Bar
- [ ] Crear `shared/widgets/bottom_nav_bar.dart`
  - [ ] 5 tabs: Home, Tienda, Rutinas, Progreso, Perfil
  - [ ] Íconos personalizados
  - [ ] Indicador activo con neón verde

### Extra.2 Pantalla Home
- [ ] `features/home/screens/home_screen.dart`
  - [ ] AppBar con logo y nombre del usuario
  - [ ] Sección "Bienvenido"
  - [ ] Cards de acceso rápido:
    - [ ] Ver Tienda
    - [ ] Generar Rutina con IA
    - [ ] Registrar Entrenamiento
    - [ ] Ver Progreso
    - [ ] Recomendaciones
  - [ ] Sección "Actividad Reciente"
    - [ ] Última rutina
    - [ ] Último entrenamiento
    - [ ] Última orden
  - [ ] Sección "Productos Recomendados" (preview)

### Extra.3 Widgets de Home
- [ ] `features/home/widgets/quick_action_card.dart`
- [ ] `features/home/widgets/recent_activity_item.dart`
- [ ] `features/home/widgets/home_header.dart`

### Extra.4 Integración con Bottom Nav
- [ ] Implementar navegación entre tabs
- [ ] Mantener estado de cada tab
- [ ] Badge en tab de tienda (número de items en carrito)

### ✅ Criterios de Completación Fase Extra
- [ ] Bottom nav funcionando correctamente
- [ ] Home mostrando resumen de todas las secciones
- [ ] Navegación fluida entre tabs
- [ ] Cards de acceso rápido navegando correctamente
- [ ] Badge de carrito actualizando en tiempo real

---

## 🔧 FASE 8: OPTIMIZACIÓN, TESTING Y PULIDO

**Duración estimada:** 3-4 días  
**Objetivo:** Optimizar performance, agregar tests, corregir bugs, pulir UI/UX.

### 8.1 Optimización de Performance
- [ ] Implementar lazy loading de imágenes
- [ ] Optimizar queries a API (agregar cache inteligente)
- [ ] Implementar pagination en todas las listas
- [ ] Optimizar re-renders innecesarios
- [ ] Comprimir assets (imágenes)
- [ ] Implementar debounce en búsquedas
- [ ] Revisar y optimizar providers (evitar rebuild completo)

### 8.2 Manejo de Conectividad
- [ ] Detectar cuando no hay internet
- [ ] Mostrar banner de "Sin conexión"
- [ ] Queue de requests para cuando vuelva conexión
- [ ] Modo offline (datos en cache)

### 8.3 Testing
- [ ] Tests unitarios:
  - [ ] Servicios (auth, productos, rutinas, etc.)
  - [ ] Providers (lógica de negocio)
  - [ ] Utilidades (validators, formatters)
- [ ] Tests de widgets:
  - [ ] Widgets reutilizables (buttons, cards, etc.)
  - [ ] Pantallas críticas (login, checkout)
- [ ] Tests de integración:
  - [ ] Flujo completo: Login → Comprar producto → Ver orden
  - [ ] Flujo: Generar rutina → Ver detalle → Marcar activa

### 8.4 Manejo de Errores Robusto
- [ ] Revisar todos los try-catch
- [ ] Mensajes de error amigables para el usuario
- [ ] Logger enviando errores críticos (opcional: Sentry, Firebase Crashlytics)
- [ ] Recuperación de errores cuando es posible

### 8.5 Accesibilidad
- [ ] Agregar Semantics a todos los widgets importantes
- [ ] Verificar contraste de colores
- [ ] Tamaños de texto legibles
- [ ] Verificar con TalkBack/VoiceOver

### 8.6 Animaciones y Transiciones
- [ ] Hero animations en imágenes de productos
- [ ] Animaciones de entrada en listas (stagger)
- [ ] Transiciones suaves entre pantallas
- [ ] Loading animations atractivas
- [ ] Micro-interactions en botones

### 8.7 UI/UX Refinement
- [ ] Revisar todos los loading states
- [ ] Revisar todos los empty states
- [ ] Revisar todos los error states
- [ ] Consistencia en spacing y padding
- [ ] Consistencia en tamaños de fuentes
- [ ] Feedback visual en todas las acciones

### 8.8 Internacionalización (Opcional)
- [ ] Configurar intl para español
- [ ] Extraer strings a archivos de traducción
- [ ] Soporte para inglés (bonus)

### 8.9 Bug Fixing
- [ ] Crear lista de bugs encontrados
- [ ] Priorizar por severidad
- [ ] Corregir bugs críticos
- [ ] Corregir bugs menores

### 8.10 Code Review y Refactoring
- [ ] Revisar código duplicado
- [ ] Extraer lógica común
- [ ] Mejorar nombres de variables/funciones
- [ ] Agregar comentarios donde sea necesario
- [ ] Eliminar código comentado
- [ ] Eliminar imports no usados

### ✅ Criterios de Completación Fase 8
- [ ] App corriendo sin errores en consola
- [ ] Tests críticos pasando
- [ ] Performance aceptable (60fps)
- [ ] Manejo de conectividad implementado
- [ ] Errores manejados elegantemente
- [ ] UI/UX pulida y consistente
- [ ] Código limpio y documentado

---

## 🚀 FASE 9: DESPLIEGUE Y DISTRIBUCIÓN

**Duración estimada:** 2-3 días  
**Objetivo:** Preparar app para producción, generar builds, publicar en stores.

### 9.1 Configuración de Producción
- [ ] Configurar `environment.dart` para producción
- [ ] Actualizar API_URL a URL de producción del backend
- [ ] Verificar que no hay logs de debug en código
- [ ] Configurar Sentry/Firebase Crashlytics para errores en prod

### 9.2 App Branding
- [ ] Cambiar nombre de la app en:
  - [ ] `android/app/src/main/AndroidManifest.xml`
  - [ ] `ios/Runner/Info.plist`
  - [ ] `pubspec.yaml`
- [ ] Configurar App ID (bundle identifier)
  - [ ] Android: `com.blackgym.app`
  - [ ] iOS: `com.blackgym.app`

### 9.3 Iconos y Splash Screen Finales
- [ ] Icono de alta resolución (1024x1024)
- [ ] Generar iconos para todas las plataformas
- [ ] Splash screen con logo Black Gym
- [ ] Verificar en dispositivos reales

### 9.4 Configuración Android
- [ ] Actualizar `android/app/build.gradle`:
  - [ ] `versionCode` y `versionName`
  - [ ] `minSdkVersion` (mínimo 21)
  - [ ] `targetSdkVersion` (34+)
- [ ] Generar keystore para firma:
  ```bash
  keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
  ```
- [ ] Configurar `android/key.properties`
- [ ] Actualizar `android/app/build.gradle` con firma
- [ ] Agregar permisos necesarios en AndroidManifest

### 9.5 Configuración iOS
- [ ] Abrir `ios/Runner.xcworkspace` en Xcode
- [ ] Configurar Team y Signing
- [ ] Actualizar `CFBundleVersion` y `CFBundleShortVersionString`
- [ ] Configurar permisos en Info.plist (si se necesitan)
- [ ] Verificar que compile sin errores

### 9.6 Build de Android (APK/AAB)
- [ ] Build de prueba:
  ```bash
  flutter build apk --release
  ```
- [ ] Probar APK en dispositivo real
- [ ] Build para Play Store:
  ```bash
  flutter build appbundle --release
  ```
- [ ] Verificar tamaño del bundle (<150MB ideal)

### 9.7 Build de iOS (IPA)
- [ ] Build en modo release:
  ```bash
  flutter build ios --release
  ```
- [ ] Probar en dispositivo real iOS
- [ ] Archivar en Xcode para App Store

### 9.8 Documentación
- [ ] Crear README.md con:
  - [ ] Descripción de la app
  - [ ] Screenshots
  - [ ] Instrucciones de instalación
  - [ ] Instrucciones para desarrolladores
- [ ] Crear CHANGELOG.md con versión 1.0.0
- [ ] Documentar endpoints usados del backend
- [ ] Crear guía de usuario (opcional)

### 9.9 Google Play Store (Android)
- [ ] Crear cuenta de Google Play Developer (si no existe)
- [ ] Crear nueva aplicación en Play Console
- [ ] Completar ficha de la app:
  - [ ] Descripción corta y larga
  - [ ] Screenshots (al menos 2 por dispositivo)
  - [ ] Icono de alta resolución
  - [ ] Gráfico destacado
  - [ ] Categoría
  - [ ] Clasificación de contenido
- [ ] Subir AAB
- [ ] Crear release (Internal Testing primero)
- [ ] Invitar testers (opcional)
- [ ] Después de pruebas, pasar a Production

### 9.10 Apple App Store (iOS)
- [ ] Crear cuenta de Apple Developer (si no existe)
- [ ] Crear App ID en Developer Portal
- [ ] Crear app en App Store Connect
- [ ] Completar información de la app:
  - [ ] Descripción
  - [ ] Screenshots (varios tamaños)
  - [ ] Palabras clave
  - [ ] Categoría
- [ ] Subir build desde Xcode o Transporter
- [ ] Completar información de privacidad
- [ ] Enviar para revisión

### 9.11 Testing en Producción
- [ ] Instalar app desde stores
- [ ] Verificar que se conecta al backend de producción
- [ ] Probar flujos críticos:
  - [ ] Registro e inicio de sesión
  - [ ] Crear orden
  - [ ] Generar rutina con IA
- [ ] Verificar que no hay crashes

### 9.12 Monitoreo Post-Launch
- [ ] Configurar analytics (Firebase Analytics, opcional)
- [ ] Monitorear crashes en Crashlytics/Sentry
- [ ] Revisar reviews en stores
- [ ] Recopilar feedback de usuarios

### ✅ Criterios de Completación Fase 9
- [ ] App compilando sin errores en release mode
- [ ] APK/AAB generados para Android
- [ ] IPA generado para iOS (si aplica)
- [ ] App publicada en Google Play Store
- [ ] App publicada en Apple App Store (si aplica)
- [ ] Documentación completa
- [ ] Monitoreo configurado

---

## 📋 CHECKLIST GENERAL DE COMPLETACIÓN

### Funcionalidades Core
- [ ] Autenticación (registro, login, logout)
- [ ] Tienda (catálogo, búsqueda, carrito, checkout)
- [ ] Rutinas (generar con IA, ver, crear, editar)
- [ ] Progreso (registrar mediciones, gráficas, estadísticas)
- [ ] Entrenamientos (registrar, historial, estadísticas)
- [ ] Recomendaciones IA (ver, regenerar)
- [ ] Perfil (ver, editar, cambiar contraseña)

### Calidad de Código
- [ ] Arquitectura limpia y escalable
- [ ] Separación de responsabilidades
- [ ] Código reutilizable
- [ ] Manejo robusto de errores
- [ ] Logging apropiado
- [ ] Comentarios donde sea necesario

### UI/UX
- [ ] Diseño consistente con Black Gym (verde neón + negro)
- [ ] Responsive en múltiples tamaños de pantalla
- [ ] Loading states en todas las operaciones
- [ ] Error states con mensajes claros
- [ ] Empty states con ilustraciones
- [ ] Animaciones suaves y apropiadas

### Performance
- [ ] Carga rápida de pantallas
- [ ] Smooth scrolling en listas
- [ ] Imágenes optimizadas y cacheadas
- [ ] No memory leaks
- [ ] 60fps en animaciones

### Testing
- [ ] Tests unitarios críticos
- [ ] Tests de widgets importantes
- [ ] Tests de integración de flujos principales
- [ ] Testing manual en dispositivos reales

### Documentación
- [ ] README completo
- [ ] Código documentado
- [ ] Endpoints del backend documentados
- [ ] Guía de instalación para desarrolladores

### Despliegue
- [ ] App en Google Play Store
- [ ] App en Apple App Store (opcional)
- [ ] Versión 1.0.0 publicada

---

## 🛠️ STACK TECNOLÓGICO DEFINITIVO

### Frontend (Flutter)
- **Framework:** Flutter 3.x
- **Lenguaje:** Dart 3.x
- **State Management:** Provider / Riverpod
- **Networking:** Dio / HTTP
- **Storage:** SharedPreferences + FlutterSecureStorage
- **Navegación:** GoRouter
- **UI:** Diseño Custom Moderno (sin Material 3, totalmente personalizado)
- **Gráficas:** fl_chart
- **Caché de Imágenes:** cached_network_image

### Backend (Ya implementado)
- **Framework:** Node.js + Express
- **Base de Datos:** PostgreSQL (Supabase)
- **Autenticación:** JWT
- **IA:** Google Gemini API

---

## 📞 CONTACTO Y SOPORTE

Para dudas o problemas durante el desarrollo:
- **Backend:** Ver documentación en `Black_Gym_Backend/`
- **Endpoints:** Ver `Black_Gym_Backend/PLAN_APP_MOVIL.md`
- **Frontend Web:** Ver `Proyecto_Black_Gym_1/` como referencia de diseño

---

## 📝 NOTAS IMPORTANTES

### Convenciones de Código
- Usar **snake_case** para archivos y carpetas
- Usar **PascalCase** para clases
- Usar **camelCase** para variables y funciones
- Comentar código complejo
- Extraer widgets cuando tengan más de 100 líneas

### Git Workflow
- Hacer commits frecuentes con mensajes descriptivos
- Formato de commit: `[FASE-X] Descripción corta`
- Ejemplos:
  - `[FASE-0] Configurar dependencias iniciales`
  - `[FASE-2] Implementar login screen`
  - `[FASE-3] Agregar carrito de compras`

### Tips de Desarrollo
1. **Fase por fase:** No saltar fases, completar una antes de la siguiente
2. **Testing continuo:** Probar en dispositivo real frecuentemente
3. **Hot Reload es tu amigo:** Úsalo constantemente para ver cambios
4. **Logs:** Usar logger para debugging
5. **Commitear frecuentemente:** No perder trabajo
6. **Refactorizar cuando sea necesario:** No dejar deuda técnica acumularse

---

## 🎯 OBJETIVOS DE CALIDAD

Al finalizar el desarrollo, la app debe cumplir:

✅ **Funcionalidad:** Todas las features implementadas y funcionando  
✅ **Performance:** Carga rápida, smooth scrolling, sin lag  
✅ **UI/UX:** Diseño atractivo, consistente, intuitivo  
✅ **Estabilidad:** Sin crashes, manejo robusto de errores  
✅ **Seguridad:** JWT guardado de forma segura, validaciones  
✅ **Escalabilidad:** Código limpio y fácil de mantener  
✅ **Testing:** Cobertura de tests en funcionalidades críticas  

---

## 🏁 PRÓXIMOS PASOS

1. ✅ Revisar este roadmap completo
2. ⏭️ Iniciar **FASE 0: Setup Inicial**
3. 📝 Marcar checkboxes a medida que se completen
4. 🚀 ¡Construir la mejor app de fitness con IA!

---

**Última actualización:** 11 de octubre de 2025  
**Versión del Roadmap:** 1.0  
**Estado:** 🟢 Fase 1 COMPLETADA (100%) - Listo para Fase 2: Autenticación

---

**¡Vamos a construir algo increíble! 💪⚡**
