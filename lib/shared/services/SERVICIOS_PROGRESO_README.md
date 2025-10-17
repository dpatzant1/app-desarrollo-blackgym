# 🔧 SERVICIOS DE PROGRESO Y ENTRENAMIENTOS

## ✅ COMPLETADO - FASE 5.2

Esta carpeta contiene los servicios para interactuar con la API del backend relacionados con el tracking de progreso y entrenamientos de Black Gym.

---

## 📦 SERVICIOS IMPLEMENTADOS

### 1. **ProgresoService** (`progreso_service.dart`) ✅

**Descripción:** Servicio para gestionar el tracking de progreso físico del usuario.

**Patrón:** Singleton (única instancia en toda la app)

#### **Métodos Disponibles:**

##### `registrarProgreso({required double peso, String? notas})`
Registra una nueva medición de progreso.

**Parámetros:**
- `peso` (required): Peso en kg (20-300)
- `notas` (optional): Notas adicionales

**Validaciones:**
- Peso > 0
- Peso entre 20-300 kg

**Ejemplo:**
```dart
final service = ProgresoService();

try {
  final progreso = await service.registrarProgreso(
    peso: 75.5,
    notas: 'Me siento con más energía',
  );
  print('✅ Progreso registrado: ${progreso.id}');
} on ValidationException catch (e) {
  print('❌ Error de validación: ${e.message}');
} on AppException catch (e) {
  print('❌ Error: ${e.message}');
}
```

##### `getHistorialProgreso({int limite = 30, String? fechaDesde, String? fechaHasta})`
Obtiene el historial de mediciones con filtros.

**Parámetros:**
- `limite` (optional): Máximo de registros (default: 30)
- `fechaDesde` (optional): Fecha inicial (YYYY-MM-DD)
- `fechaHasta` (optional): Fecha final (YYYY-MM-DD)

**Ejemplo:**
```dart
final historial = await service.getHistorialProgreso(
  limite: 50,
  fechaDesde: '2024-01-01',
  fechaHasta: '2024-12-31',
);

print('📊 Total de registros: ${historial.length}');
for (final progreso in historial) {
  print('${progreso.fechaFormateada}: ${progreso.peso} kg');
}
```

##### `getEstadisticasProgreso()`
Obtiene estadísticas calculadas del progreso.

**Retorna:**
- Comparación inicial vs actual
- Promedios, mínimos, máximos
- Días de seguimiento
- Frecuencia de registro

**Ejemplo:**
```dart
final stats = await service.getEstadisticasProgreso();

print('Peso inicial: ${stats.comparacion.inicial.peso} kg');
print('Peso actual: ${stats.comparacion.actual.peso} kg');
print('Cambio: ${stats.comparacion.diferencias.descripcion}');
print('Promedio: ${stats.estadisticas.pesoPromedio} kg');
```

##### `getUltimoProgreso()`
Obtiene la medición más reciente.

**Ejemplo:**
```dart
final ultimo = await service.getUltimoProgreso();
print('Última medición: ${ultimo.peso} kg (${ultimo.fechaFormateada})');
```

##### `eliminarProgreso(int id)`
Elimina un registro de progreso.

**Parámetros:**
- `id` (required): ID del registro

**Ejemplo:**
```dart
final eliminado = await service.eliminarProgreso(5);
if (eliminado) {
  print('✅ Registro eliminado');
}
```

---

### 2. **EntrenamientosService** (`entrenamientos_service.dart`) ✅

**Descripción:** Servicio para gestionar el historial de entrenamientos del usuario.

**Patrón:** Singleton (única instancia en toda la app)

#### **Métodos Disponibles:**

##### `registrarEntrenamiento({int? rutinaId, required int duracionMinutos, String? notas, bool completado = true})`
Registra una nueva sesión de entrenamiento.

**Parámetros:**
- `rutinaId` (optional): ID de la rutina seguida
- `duracionMinutos` (required): Duración en minutos (1-600)
- `notas` (optional): Notas sobre el entrenamiento
- `completado` (optional): Si fue completado (default: true)

**Validaciones:**
- Duración > 0
- Duración <= 600 minutos (10 horas)

**Ejemplo:**
```dart
final service = EntrenamientosService();

try {
  final entrenamiento = await service.registrarEntrenamiento(
    rutinaId: 5,
    duracionMinutos: 90,
    notas: 'Aumenté 5kg en sentadilla',
    completado: true,
  );
  print('✅ Entrenamiento registrado: ${entrenamiento.titulo}');
} on ValidationException catch (e) {
  print('❌ Error de validación: ${e.message}');
}
```

##### `getHistorialEntrenamientos({int limite = 30, String? fechaDesde, String? fechaHasta, int? rutinaId})`
Obtiene el historial de entrenamientos con filtros.

**Parámetros:**
- `limite` (optional): Máximo de registros (default: 30)
- `fechaDesde` (optional): Fecha inicial (YYYY-MM-DD)
- `fechaHasta` (optional): Fecha final (YYYY-MM-DD)
- `rutinaId` (optional): Filtrar por rutina específica

**Ejemplo:**
```dart
final historial = await service.getHistorialEntrenamientos(
  limite: 50,
  fechaDesde: '2024-10-01',
  rutinaId: 5,
);

print('🏋️ Total entrenamientos: ${historial.length}');
for (final entrenamiento in historial) {
  print('${entrenamiento.fechaFormateada}: ${entrenamiento.titulo} - ${entrenamiento.duracionFormateada}');
}
```

##### `getEstadisticasEntrenamientos({String periodo = 'mes'})`
Obtiene estadísticas de entrenamientos para un periodo.

**Parámetros:**
- `periodo` (optional): 'semana', 'mes', 'año', 'total' (default: 'mes')

**Retorna:**
- Total de entrenamientos y tiempo
- Entrenamientos completados/incompletos
- Días activos y racha actual
- Rutinas más usadas
- Frecuencia semanal

**Ejemplo:**
```dart
final stats = await service.getEstadisticasEntrenamientos(
  periodo: 'mes',
);

print('Total entrenamientos: ${stats.resumen.totalEntrenamientos}');
print('Total horas: ${stats.resumen.totalHoras}');
print('Racha actual: ${stats.resumen.rachaActualDias} días');
print('Frecuencia semanal: ${stats.resumen.frecuenciaSemanal}');
print('% Completitud: ${stats.resumen.porcentajeCompletitud.toStringAsFixed(1)}%');

// Rutinas más usadas
for (final rutina in stats.rutinasMasUsadas) {
  print('${rutina.nombre}: ${rutina.vecesRealizada} veces');
}
```

##### `actualizarEntrenamiento({required int id, int? duracionMinutos, String? notas, bool? completado})`
Actualiza un entrenamiento existente.

**Parámetros:**
- `id` (required): ID del entrenamiento
- `duracionMinutos` (optional): Nueva duración
- `notas` (optional): Nuevas notas
- `completado` (optional): Nuevo estado

**Ejemplo:**
```dart
final actualizado = await service.actualizarEntrenamiento(
  id: 10,
  duracionMinutos: 95,
  notas: 'Actualizado: Excelente sesión',
);
print('✅ Entrenamiento actualizado');
```

##### `eliminarEntrenamiento(int id)`
Elimina un entrenamiento.

**Parámetros:**
- `id` (required): ID del entrenamiento

**Ejemplo:**
```dart
final eliminado = await service.eliminarEntrenamiento(10);
if (eliminado) {
  print('✅ Entrenamiento eliminado');
}
```

---

## 🔗 RELACIÓN CON EL BACKEND

### **ProgresoService** → Endpoints:
- `POST /progreso` → `registrarProgreso()`
- `GET /progreso` → `getHistorialProgreso()`
- `GET /progreso/estadisticas` → `getEstadisticasProgreso()`
- `GET /progreso/ultimo` → `getUltimoProgreso()`
- `DELETE /progreso/:id` → `eliminarProgreso()`

### **EntrenamientosService** → Endpoints:
- `POST /entrenamientos` → `registrarEntrenamiento()`
- `GET /entrenamientos` → `getHistorialEntrenamientos()`
- `GET /entrenamientos/estadisticas` → `getEstadisticasEntrenamientos()`
- `PUT /entrenamientos/:id` → `actualizarEntrenamiento()`
- `DELETE /entrenamientos/:id` → `eliminarEntrenamiento()`

**Ver:** `lib/core/network/api_endpoints.dart` para URLs completas

---

## 🎨 PATRONES IMPLEMENTADOS

### ✅ **1. Singleton Pattern**
```dart
class ProgresoService {
  static final ProgresoService _instance = ProgresoService._internal();
  factory ProgresoService() => _instance;
  ProgresoService._internal();
}
```

### ✅ **2. Dependency Injection**
```dart
final ApiClient _apiClient = ApiClient.instance();
```

### ✅ **3. Error Handling Robusto**
```dart
try {
  // Request
} on ValidationException {
  rethrow; // Propagar errores de validación
} on AppException {
  rethrow; // Propagar errores de la app
} catch (e, stackTrace) {
  AppLogger.e('Error', e, stackTrace);
  throw AppException(...);
}
```

### ✅ **4. Logging Completo**
```dart
AppLogger.i('✅ Operación exitosa');
AppLogger.e('❌ Error', e, stackTrace);
AppLogger.d('📊 Datos obtenidos');
```

### ✅ **5. Validaciones Pre-Request**
```dart
if (peso <= 0) {
  throw ValidationException(message: 'El peso debe ser mayor a 0');
}
```

---

## 🚨 MANEJO DE ERRORES

Ambos servicios lanzan excepciones específicas:

### **ValidationException**
- Datos inválidos proporcionados por el usuario
- Ejemplo: peso fuera de rango, duración negativa

### **NotFoundException**
- Recurso no encontrado en el servidor
- Ejemplo: registro de progreso no existe

### **AppException**
- Error general de la aplicación
- Ejemplo: error de conexión, error del servidor

**Ejemplo de manejo:**
```dart
try {
  final progreso = await service.registrarProgreso(peso: 75.5);
} on ValidationException catch (e) {
  // Mostrar error de validación al usuario
  showSnackbar('Error: ${e.message}');
} on NetworkException catch (e) {
  // Sin conexión a internet
  showSnackbar('Sin conexión a internet');
} on AppException catch (e) {
  // Error general
  showSnackbar('Error: ${e.message}');
}
```

---

## 📚 INTEGRACIÓN CON PROVIDERS

Estos servicios serán consumidos por los providers en la siguiente fase:

```dart
// Ejemplo en ProgressProvider
class ProgressProvider extends ChangeNotifier {
  final ProgresoService _service = ProgresoService();
  
  Future<void> registrarProgreso(double peso, String? notas) async {
    try {
      _estado = EstadoCarga.cargando;
      notifyListeners();
      
      final progreso = await _service.registrarProgreso(
        peso: peso,
        notas: notas,
      );
      
      _historial.insert(0, progreso);
      _estado = EstadoCarga.exitoso;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _estado = EstadoCarga.error;
      notifyListeners();
    }
  }
}
```

---

## ✅ **CARACTERÍSTICAS DESTACADAS**

1. ✅ **Documentación completa** con ejemplos de uso
2. ✅ **Validaciones pre-request** para evitar errores innecesarios
3. ✅ **Logging detallado** para debugging
4. ✅ **Error handling robusto** con excepciones específicas
5. ✅ **Singleton pattern** para única instancia
6. ✅ **Query parameters dinámicos** para filtros flexibles
7. ✅ **Parámetros opcionales** con valores default razonables
8. ✅ **Alineación 100%** con el backend de Node.js
9. ✅ **Tipado fuerte** con modelos generados
10. ✅ **Siguiendo el patrón** de `AuthService`

---

## 🔄 **PRÓXIMOS PASOS - FASE 5.3**

**Providers:**
- [ ] `features/progress/providers/progress_provider.dart`
- [ ] `features/progress/providers/workouts_provider.dart`

Estos providers encapsularán la lógica de estado y notificarán a la UI de cambios.

---

## 📝 **NOTAS IMPORTANTES**

- ✅ **Sin tests** según instrucciones del usuario
- ✅ **Proyecto limpio** - Solo archivos necesarios
- ✅ **Seguimiento estricto** del patrón `auth_service.dart`
- ✅ **0 errores de compilación**
- ✅ **Listo para ser consumido** por providers

---

**Fecha de creación:** 14 de octubre de 2025  
**Estado:** ✅ COMPLETADO  
**Fase:** 5.2 - Servicios de Progreso  
**Siguiente:** 5.3 - Providers de Progreso
