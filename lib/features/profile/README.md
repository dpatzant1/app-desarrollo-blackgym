# 👤 MÓDULO DE PERFIL Y CONFIGURACIÓN

Módulo para gestionar el perfil del usuario, configuraciones de la app y opciones de cuenta.

---

## 📁 Estructura del Módulo

```
lib/features/profile/
├── providers/
│   └── profile_provider.dart          # State management del perfil
├── screens/
│   ├── profile_screen.dart            # Pantalla principal de perfil
│   ├── edit_profile_screen.dart       # Editar nombre/email
│   ├── edit_fitness_screen.dart       # Editar objetivo/peso/altura
│   ├── change_password_screen.dart    # Cambiar contraseña
│   ├── settings_screen.dart           # Configuraciones de la app
│   └── about_screen.dart              # Acerca de Black Gym
├── widgets/
│   └── (widgets reutilizables del módulo)
└── FASE_7.1_7.2_COMPLETADAS.md       # Documentación de completación
```

---

## 🎯 Funcionalidades Principales

### ✅ Completadas (Fase 7.1 - 7.6)

1. **Modelo de Usuario** (reutilizado)
   - Campos: id, nombre, email, objetivo, peso, altura
   - Getters: `hasFitnessData`, `imc`

2. **Modelo de Configuraciones**
   - `AppSettings` con 8 campos configurables
   - Persistencia en LocalStorage

3. **Servicio de Perfil**
   - `getPerfil()` - Obtener datos del usuario
   - `actualizarPerfil()` - Actualizar nombre/email
   - `actualizarDatosFitness()` - Actualizar objetivo/peso/altura
   - `cambiarPassword()` - Cambiar contraseña
   - `eliminarCuenta()` - Eliminar cuenta (BONUS)

4. **Profile Provider** 🆕
   - State management con ChangeNotifier
   - 14 métodos (carga, actualización, configuración)
   - 11 getters públicos
   - Integración con ProfileService y AuthService
   - Manejo robusto de errores

5. **Pantalla de Perfil** 🆕
   - Header con avatar e iniciales
   - Sección de datos fitness (con/sin datos)
   - Cálculo automático de IMC con código de colores
   - Estadísticas generales (placeholders)
   - Menú de 6 opciones
   - Logout con confirmación implementado
   - Pull to refresh
   - Estados de loading/error/empty

6. **Editar Perfil Screen** 🆕
   - Formulario nombre/email
   - Validaciones en tiempo real
   - Detección de cambios
   - Integración con ProfileProvider

7. **Editar Fitness Screen** 🆕
   - Formulario objetivo/peso/altura
   - Validaciones de rangos
   - Cálculo de IMC en tiempo real
   - Radio buttons personalizados
   - Integración con ProfileProvider

### ⏳ Pendientes (Fase 7.7+)
   - Cambiar contraseña
   - Configuración de la app
   - Acerca de

6. **Funcionalidad de Logout**
   - Cerrar sesión desde perfil
   - Limpiar storage y providers
   - Navegar a login

---

## 🔧 Servicios y Modelos Utilizados

### Servicios
- `ProfileService` - CRUD de perfil de usuario
- `AuthService` - Para logout

### Modelos
- `User` - Datos del usuario (`shared/models/user.dart`)
- `AppSettings` - Configuraciones locales (`shared/models/app_settings.dart`)

### Storage
- `SecureStorage` - Token JWT (automático en requests)
- `LocalStorage` - Configuraciones de la app (AppSettings)

---

## 📡 Endpoints del Backend

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| GET | `/usuarios/perfil` | Obtener perfil del usuario |
| PUT | `/usuarios/perfil` | Actualizar nombre/email |
| PUT | `/usuarios/datos-fitness` | Actualizar objetivo/peso/altura |
| PUT | `/usuarios/cambiar-password` | Cambiar contraseña |
| DELETE | `/usuarios/cuenta` | Eliminar cuenta |

**Headers requeridos:** `Authorization: Bearer <token>`

---

## 🎨 Diseño UI (Pendiente)

### Colores
- **Primary:** Verde neón `#27C862`
- **Background:** Negro `#000000`
- **Surface:** Gris oscuro `#1A1A1A`
- **Text:** Blanco `#FFFFFF`

### Componentes Reutilizables
- `AppButton` - Botones con estilo Black Gym
- `AppTextField` - Inputs personalizados
- `AppCard` - Cards con borde neón
- `AppAppBar` - AppBar consistente

---

## 📊 Estado de Completación

| Subfase | Estado | Progreso |
|---------|--------|----------|
| 7.1 Modelos | ✅ Completado | 100% |
| 7.2 Servicios | ✅ Completado | 100% |
| 7.3 Provider | ✅ Completado | 100% |
| 7.4 Pantalla Perfil | ✅ Completado | 100% |
| 7.5 Editar Perfil | ✅ Completado | 100% |
| 7.6 Editar Fitness | ✅ Completado | 100% |
| 7.7 Cambiar Password | ⏳ Pendiente | 0% |
| 7.8 Configuración | ⏳ Pendiente | 0% |
| 7.9 Acerca de | ⏳ Pendiente | 0% |
| 7.10 Logout | ✅ Completado | 100% |

**Progreso Total Fase 7:** 60% (6 de 10 subfases)

---

## 🚀 Próximos Pasos

1. **Crear Pantalla Cambiar Contraseña** (7.7)
   - Formulario seguro: contraseña actual, nueva, confirmar
   - Validaciones de seguridad (mínimo 6 caracteres)
   - Integración con ProfileProvider.cambiarPassword()

2. **Crear Pantalla Configuración** (7.8)
   - Toggles y selectores de preferencias
   - Persistencia de configuraciones en LocalStorage
   - Opción eliminar cuenta con confirmación múltiple
   - Info de versión de la app

3. **Crear Pantalla Acerca de** (7.9)
   - Logo de Black Gym
   - Información de la app
   - Links y contacto
   - Redes sociales

---

## 📝 Notas de Desarrollo

### Validaciones Importantes
- **Email:** Validación con regex
- **Peso:** 1 - 500 kg
- **Altura:** 0.5 - 3 m
- **Contraseña:** Mínimo 6 caracteres

### Manejo de Errores
- `ValidationException` - Errores de validación
- `UnauthorizedException` - Sesión expirada o credenciales incorrectas
- `ServerException` - Errores del servidor

### Logging
- Todos los servicios tienen logging completo
- Niveles: info (ℹ️), debug (🔍), error (❌), success (✅)

---

**Última actualización:** 12 de enero de 2025  
**Ver detalles:** `FASE_7.5_7.6_COMPLETADAS.md`
