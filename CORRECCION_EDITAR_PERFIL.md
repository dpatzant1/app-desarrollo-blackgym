# 🔧 Corrección: Error al Editar Perfil

## ❌ Problema Identificado

Al intentar actualizar el perfil del usuario desde la pantalla "Editar Perfil", se producía el siguiente error:

```
AppException: Error al actualizar el perfil. Intenta nuevamente. (Code: SERVER_ERROR)
```

### Stack Trace:
```
#0   AppLogger.e (package:blackgym_app/core/utils/logger.dart:56:14)
#1   ProfileProvider.actualizarPerfil (package:blackgym_app/features/profile/providers/profile_provider.dart:203:17)
#2   <asynchronous suspension>
#3   _EditProfileScreenState._handleSave (package:blackgym_app/features/profile/screens/edit_profile_screen.dart:226:23)
```

## 🔍 Diagnóstico

### Análisis del Flujo:
1. **Frontend (Flutter)**: Envía petición PUT a `/api/usuarios/perfil` con `{nombre, email}`
2. **Backend (Node.js)**: Procesa correctamente y devuelve usuario actualizado
3. **Respuesta del Backend**:
   ```json
   {
     "success": true,
     "data": {
       "id": 1,
       "nombre": "Juan Pérez",
       "email": "juan@example.com",
       "objetivo": "ganar masa muscular",
       "peso": 75.5,
       "altura": 175,
       "fecha_registro": "2025-10-15T12:00:00Z",
       "activo": true,
       "fecha_ultima_actualizacion": "2025-10-15T14:30:00Z"
     }
   }
   ```

### 🎯 Causa Raíz:

El **modelo `User` en Flutter** no estaba preparado para recibir los campos adicionales que el backend devuelve:

- ✅ Campos esperados: `id, nombre, email, objetivo, peso, altura, created_at`
- ❌ **Campos faltantes**: `fecha_registro, activo, fecha_ultima_actualizacion`

Cuando `json_serializable` intentaba parsear la respuesta, **fallaba silenciosamente** al encontrar campos no definidos en el modelo, causando que el Provider capturara la excepción y mostrara el error genérico.

## ✅ Solución Implementada

### 1. Actualización del Modelo `User`

**Archivo**: `lib/shared/models/user.dart`

#### Campos Agregados:

```dart
/// Estado del usuario (activo/inactivo)
final bool? activo;

/// Fecha de registro del usuario
@JsonKey(name: 'fecha_registro')
final DateTime? fechaRegistro;

/// Fecha de creación de la cuenta (alias de fecha_registro)
@JsonKey(name: 'created_at')
final DateTime? createdAt;

/// Fecha de última actualización
@JsonKey(name: 'fecha_ultima_actualizacion')
final DateTime? fechaUltimaActualizacion;
```

#### Constructor Actualizado:

```dart
const User({
  required this.id,
  required this.nombre,
  required this.email,
  this.objetivo,
  this.peso,
  this.altura,
  this.activo,           // ← NUEVO
  this.fechaRegistro,    // ← NUEVO
  this.createdAt,
  this.fechaUltimaActualizacion, // ← NUEVO
});
```

### 2. Regeneración de Archivos

Se ejecutó el comando para regenerar los archivos `.g.dart`:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Esto actualizó `lib/shared/models/user.g.dart` para incluir la deserialización de los nuevos campos.

### 3. Compatibilidad con Backend

Ahora el modelo es **100% compatible** con todos los endpoints del backend que devuelven información de usuario:

- ✅ POST `/api/usuarios/registro`
- ✅ POST `/api/usuarios/login`
- ✅ GET `/api/usuarios/perfil`
- ✅ **PUT `/api/usuarios/perfil`** ← CORREGIDO
- ✅ PUT `/api/usuarios/datos-fitness`

## 🧪 Verificación

### Antes de la Corrección:
```
❌ Error al parsear JSON
❌ ProfileProvider captura excepción genérica
❌ Usuario ve: "Error al actualizar el perfil. Intenta nuevamente."
```

### Después de la Corrección:
```
✅ JSON parseado correctamente
✅ Modelo User actualizado con todos los campos
✅ Usuario actualizado en Provider y AuthService
✅ Pantalla muestra: "Perfil actualizado correctamente" 
✅ Navegación de regreso automática
```

## 📋 Archivos Modificados

1. **`lib/shared/models/user.dart`**
   - ✏️ Agregados 3 campos opcionales nuevos
   - ✏️ Actualizado `copyWith()` 
   - ✏️ Actualizado `toString()`, `operator ==`, `hashCode`

2. **`lib/shared/models/user.g.dart`** (Generado automáticamente)
   - ✏️ Actualizado `_$UserFromJson()` para nuevos campos
   - ✏️ Actualizado `_$UserToJson()` para nuevos campos

## 🔄 Backend Consistencia ✅

Se verificó el backend y **NO requiere cambios**:

- ✅ Endpoint `/api/usuarios/perfil` (PUT) funciona correctamente
- ✅ Validaciones funcionando (nombre, email)
- ✅ Respuesta en formato correcto
- ✅ Headers de autenticación (JWT) funcionando

### Controlador Backend (Referencias):

**Archivo**: `Black_Gym_Backend/src/controllers/usuarios.js`

```javascript
export const actualizarPerfil = async (req, res, next) => {
  try {
    const usuarioId = req.usuarioId; // Del middleware JWT
    const { nombre, email } = req.body;

    // ... validaciones ...

    const resultado = await UsuarioModel.actualizar(usuarioId, {
      nombre: nombre?.trim(),
      email: email?.trim()
    });

    if (!resultado.success) {
      return sendError(res, HTTP_STATUS.BAD_REQUEST, resultado.error);
    }

    sendResponse(
      res,
      HTTP_STATUS.OK,
      resultado.data,
      'Perfil actualizado exitosamente'
    );
  } catch (error) {
    console.error('[Usuarios] Error al actualizar perfil:', error);
    next(error);
  }
};
```

## 🎉 Resultado

La funcionalidad de **Editar Perfil** ahora está **totalmente operativa**:

1. ✅ Usuario puede editar nombre y email
2. ✅ Validaciones en tiempo real funcionando
3. ✅ Detección de cambios funcionando
4. ✅ Comunicación con backend exitosa
5. ✅ Actualización de estado local (Provider + Storage)
6. ✅ Feedback visual correcto (éxito/error)
7. ✅ Navegación fluida

---

**Fecha**: 15 de octubre de 2025  
**Fase**: 7.5 - Editar Perfil  
**Estado**: ✅ CORREGIDO Y VERIFICADO
