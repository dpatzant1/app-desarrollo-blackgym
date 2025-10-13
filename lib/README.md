# 📂 Estructura del Proyecto - Black Gym App

Esta es la estructura de carpetas principal del proyecto Flutter.

## 📁 Organización

```
lib/
├── main.dart                    # Punto de entrada de la aplicación
├── app.dart                     # Widget raíz (MaterialApp)
├── config/                      # Configuración global
│   ├── constants.dart          # Constantes (URLs, timeouts, límites)
│   ├── environment.dart        # Variables de entorno (dev/prod)
│   ├── theme.dart             # Sistema de tema (colores, estilos)
│   └── routes.dart            # Configuración de rutas (GoRouter)
├── core/                       # Funcionalidades core reutilizables
│   ├── errors/                # Manejo de errores
│   ├── network/               # Cliente HTTP y conectividad
│   ├── utils/                 # Utilidades (validators, formatters, etc.)
│   └── widgets/               # Widgets base reutilizables
├── features/                   # Módulos por funcionalidad
│   ├── auth/                  # Autenticación (login, registro)
│   ├── home/                  # Pantalla principal
│   ├── shop/                  # Tienda (productos, carrito, órdenes)
│   ├── routines/              # Rutinas con IA
│   ├── progress/              # Progreso y entrenamientos (TU COMPAÑERO)
│   ├── recommendations/       # Recomendaciones con IA
│   └── profile/               # Perfil y configuración (TU COMPAÑERO)
└── shared/                     # Recursos compartidos entre módulos
    ├── models/                # Modelos de datos (User, Producto, etc.)
    ├── services/              # Servicios (API calls)
    ├── providers/             # Providers de estado global
    └── widgets/               # Widgets compartidos entre features
```

## 🎯 Convenciones

### Nombres de Archivos
- **snake_case** para archivos y carpetas: `user_service.dart`, `login_screen.dart`
- **PascalCase** para clases: `UserService`, `LoginScreen`
- **camelCase** para variables y funciones: `userName`, `getUserData()`

### Organización por Feature
Cada feature puede tener su propia estructura interna:
```
features/auth/
├── screens/          # Pantallas de UI
├── widgets/          # Widgets específicos del feature
├── providers/        # Providers del feature
└── models/           # Modelos específicos (si los hay)
```

## 📦 Dependencias Principales

- **State Management:** Provider
- **Networking:** Dio
- **Routing:** GoRouter
- **Storage:** SharedPreferences + FlutterSecureStorage
- **UI:** Google Fonts, CachedNetworkImage, Shimmer, FlutterSVG

## � Módulos Actuales

### ✅ Core (Completado)
- **errors/** - Sistema de manejo de errores (30+ tipos)
- **network/** - Cliente HTTP con Dio, interceptors, endpoints
- **storage/** - SecureStorage, LocalStorage, CacheManager
- **utils/** - Validators, formatters, logger, dialogs, snackbar
- **widgets/** - 7 widgets base reutilizables

### ✅ Config (Completado)
- **constants.dart** - 50+ constantes definidas
- **environment.dart** - Variables de entorno dev/prod
- **theme.dart** - Sistema de tema completo (600+ líneas)
- **routes.dart** - GoRouter con 20+ rutas y guards

### ✅ App Principal (Completado)
- **main.dart** - Inicialización completa de servicios
- **app.dart** - MaterialApp.router con MultiProvider

### ⏳ Features (Por Implementar)
- **auth/** - Fase 2 (siguiente)
- **home/** - Fase Extra
- **shop/** - Fase 3
- **routines/** - Fase 4
- **progress/** - Fase 5
- **recommendations/** - Fase 6
- **profile/** - Fase 7

## 🎉 Estado Actual

**✅ FASE 1 COMPLETADA (100%)**

### Implementado:
- ✅ Sistema de Theme personalizado
- ✅ 7 Widgets base reutilizables
- ✅ Utilidades core completas
- ✅ Sistema de manejo de errores
- ✅ Network Layer con Dio
- ✅ Storage Layer (JWT, cache, preferences)
- ✅ Sistema de rutas con guards
- ✅ App Widget Principal integrado

### Estadísticas:
- **Líneas de código:** ~5,000+
- **Archivos creados:** 30+
- **Errores de compilación:** 0 ✅
- **Cobertura de arquitectura:** 100%

## 🚀 Próximos Pasos

### Fase 2: Sistema de Autenticación
1. Crear modelos (User, AuthResponse)
2. Implementar AuthService
3. Crear AuthProvider
4. Desarrollar pantallas (Splash, Login, Register)
5. Integrar con SecureStorage para JWT
6. Testing completo del flujo

---

**Última actualización:** 11 de octubre de 2025  
**Versión:** 2.0 (Fase 1 Completada)  
**Estado:** ✅ Arquitectura base completa - Listo para features
