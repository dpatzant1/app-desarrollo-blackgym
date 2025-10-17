# 📊 Providers de Progreso y Entrenamientos

Documentación completa de los providers del módulo de Progreso y Entrenamientos.

## 📁 Estructura de Archivos

```
lib/features/progress/providers/
├── progress_provider.dart        # Provider de progreso físico
└── workouts_provider.dart        # Provider de entrenamientos
```

---

## 📈 ProgressProvider

### Descripción

Provider que maneja el estado del módulo de progreso físico. Implementa el patrón **ChangeNotifier** de Flutter para notificar cambios de estado a la UI.

### Estados Posibles

```dart
enum ProgressState {
  initial,    // Sin datos cargados
  loading,    // Cargando datos del servidor
  loaded,     // Datos disponibles
  error,      // Error en la operación
  saving,     // Guardando nueva medición
  deleting,   // Eliminando medición
}
```

### Propiedades

#### Datos
- `List<Progreso> historial` - Lista de mediciones de progreso
- `EstadisticasProgreso? estadisticas` - Estadísticas calculadas
- `Progreso? ultimaMedicion` - Última medición registrada

#### Filtros
- `int limite` - Límite de registros (default: 30)
- `String? fechaDesde` - Filtro de fecha inicio (YYYY-MM-DD)
- `String? fechaHasta` - Filtro de fecha fin (YYYY-MM-DD)

#### Estado
- `ProgressState state` - Estado actual del provider
- `String? errorMessage` - Mensaje de error si existe

### Getters de Utilidad

```dart
bool get hasData              // ¿Hay datos cargados?
bool get hasEstadisticas      // ¿Hay estadísticas disponibles?
bool get hasFilters           // ¿Hay filtros aplicados?
bool get isLoading            // ¿Está cargando?
bool get hasError             // ¿Hay error?
```

### Métodos Públicos

#### 1. cargarHistorial()
```dart
Future<void> cargarHistorial({bool forzarRecarga = false})
```

Carga el historial de mediciones con los filtros actuales.

**Parámetros:**
- `forzarRecarga` (bool): Forzar recarga aunque ya haya datos (default: false)

**Comportamiento:**
- Si ya hay datos y no es recarga forzada, no hace nada
- Carga historial del servicio con filtros aplicados
- Actualiza `ultimaMedicion` con el primer registro
- Si es primera carga, también carga estadísticas
- Cambia estado a `loaded` al completar

**Manejo de Errores:**
- Captura `AppException` y muestra mensaje al usuario
- Vuelve a estado `loaded` si había datos previos
- Vuelve a `initial` si no había datos
- Auto-limpia error después de 3 segundos

**Ejemplo:**
```dart
// Primera carga
await progressProvider.cargarHistorial();

// Refrescar datos
await progressProvider.cargarHistorial(forzarRecarga: true);
```

#### 2. registrarProgreso()
```dart
Future<bool> registrarProgreso({
  required double peso,
  String? notas,
})
```

Registra una nueva medición de progreso.

**Parámetros:**
- `peso` (double, required): Peso en kilogramos (20-300 kg)
- `notas` (String, optional): Notas adicionales sobre la medición

**Retorno:**
- `true` si se registró exitosamente
- `false` si hubo error

**Comportamiento:**
- Cambia estado a `saving`
- Registra en el backend vía `ProgresoService`
- Agrega la nueva medición al inicio del historial local
- Actualiza `ultimaMedicion`
- Si historial > límite, remueve el último registro
- Recarga estadísticas en segundo plano
- Cambia estado a `loaded`

**Ejemplo:**
```dart
final exito = await progressProvider.registrarProgreso(
  peso: 75.5,
  notas: 'Semana de volumen',
);

if (exito) {
  // Mostrar mensaje de éxito
} else {
  // Mostrar error: progressProvider.errorMessage
}
```

#### 3. eliminarProgreso()
```dart
Future<bool> eliminarProgreso(int id)
```

Elimina una medición de progreso.

**Parámetros:**
- `id` (int, required): ID del registro a eliminar

**Retorno:**
- `true` si se eliminó exitosamente
- `false` si hubo error

**Comportamiento:**
- Cambia estado a `deleting`
- Elimina en el backend vía `ProgresoService`
- Remueve del historial local
- Actualiza `ultimaMedicion` si es necesario
- Recarga estadísticas en segundo plano

**Ejemplo:**
```dart
final exito = await progressProvider.eliminarProgreso(123);

if (exito) {
  // Registro eliminado
}
```

#### 4. actualizarFiltros()
```dart
Future<void> actualizarFiltros({
  int? limite,
  String? fechaDesde,
  String? fechaHasta,
})
```

Actualiza los filtros de búsqueda y recarga automáticamente.

**Parámetros:**
- `limite` (int, optional): Nuevo límite de registros
- `fechaDesde` (String, optional): Nueva fecha desde (YYYY-MM-DD)
- `fechaHasta` (String, optional): Nueva fecha hasta (YYYY-MM-DD)

**Ejemplo:**
```dart
// Filtrar últimos 50 registros de enero 2024
await progressProvider.actualizarFiltros(
  limite: 50,
  fechaDesde: '2024-01-01',
  fechaHasta: '2024-01-31',
);
```

#### 5. limpiarFiltros()
```dart
Future<void> limpiarFiltros()
```

Limpia todos los filtros y recarga con valores por defecto.

**Ejemplo:**
```dart
await progressProvider.limpiarFiltros();
```

#### 6. refresh()
```dart
Future<void> refresh()
```

Recarga historial y estadísticas forzadamente.

**Ejemplo:**
```dart
// En un RefreshIndicator
await progressProvider.refresh();
```

#### 7. clearError()
```dart
void clearError()
```

Limpia el mensaje de error y vuelve al estado anterior.

**Ejemplo:**
```dart
// Después de mostrar el error al usuario
progressProvider.clearError();
```

---

## 🏋️ WorkoutsProvider

### Descripción

Provider que maneja el estado del módulo de historial de entrenamientos. Implementa el patrón **ChangeNotifier** con funcionalidad extendida para filtros y estadísticas por periodo.

### Estados Posibles

```dart
enum WorkoutsState {
  initial,    // Sin datos cargados
  loading,    // Cargando datos del servidor
  loaded,     // Datos disponibles
  error,      // Error en la operación
  saving,     // Guardando nuevo entrenamiento
  updating,   // Actualizando entrenamiento
  deleting,   // Eliminando entrenamiento
}
```

### Propiedades

#### Datos
- `List<Entrenamiento> historial` - Lista de entrenamientos
- `EstadisticasEntrenamientos? estadisticas` - Estadísticas calculadas

#### Filtros
- `int limite` - Límite de registros (default: 30)
- `String? fechaDesde` - Filtro de fecha inicio (YYYY-MM-DD)
- `String? fechaHasta` - Filtro de fecha fin (YYYY-MM-DD)
- `int? rutinaId` - Filtro por rutina específica
- `String periodoEstadisticas` - Periodo para estadísticas (default: 'mes')

#### Estado
- `WorkoutsState state` - Estado actual del provider
- `String? errorMessage` - Mensaje de error si existe

### Getters de Utilidad

```dart
bool get hasData              // ¿Hay datos cargados?
bool get hasEstadisticas      // ¿Hay estadísticas disponibles?
bool get hasFilters           // ¿Hay filtros aplicados?
bool get isLoading            // ¿Está cargando?
bool get hasError             // ¿Hay error?

// Calculados del historial local
int get totalCompletados      // Total completados
int get totalIncompletos      // Total incompletos
int get duracionTotal         // Duración total en minutos
```

### Métodos Públicos

#### 1. cargarHistorial()
```dart
Future<void> cargarHistorial({bool forzarRecarga = false})
```

Carga el historial de entrenamientos con los filtros actuales.

**Funcionamiento igual a ProgressProvider.cargarHistorial()**

**Ejemplo:**
```dart
// Primera carga
await workoutsProvider.cargarHistorial();

// Refrescar
await workoutsProvider.cargarHistorial(forzarRecarga: true);
```

#### 2. registrarEntrenamiento()
```dart
Future<bool> registrarEntrenamiento({
  int? rutinaId,
  required int duracionMinutos,
  String? notas,
  bool completado = true,
})
```

Registra una nueva sesión de entrenamiento.

**Parámetros:**
- `rutinaId` (int, optional): ID de la rutina seguida
- `duracionMinutos` (int, required): Duración en minutos (1-600)
- `notas` (String, optional): Notas sobre el entrenamiento
- `completado` (bool, optional): Si fue completado (default: true)

**Retorno:**
- `true` si se registró exitosamente
- `false` si hubo error

**Comportamiento:**
- Cambia estado a `saving`
- Registra en el backend vía `EntrenamientosService`
- Agrega al inicio del historial local
- Si historial > límite, remueve el último
- Recarga estadísticas en segundo plano

**Ejemplo:**
```dart
final exito = await workoutsProvider.registrarEntrenamiento(
  rutinaId: 5,
  duracionMinutos: 45,
  notas: 'Excelente sesión de pierna',
  completado: true,
);

if (exito) {
  // Entrenamiento registrado
} else {
  // Error: workoutsProvider.errorMessage
}
```

#### 3. actualizarEntrenamiento()
```dart
Future<bool> actualizarEntrenamiento({
  required int id,
  int? duracionMinutos,
  String? notas,
  bool? completado,
})
```

Actualiza un entrenamiento existente.

**Parámetros:**
- `id` (int, required): ID del entrenamiento a actualizar
- `duracionMinutos` (int, optional): Nueva duración
- `notas` (String, optional): Nuevas notas
- `completado` (bool, optional): Nuevo estado

**Retorno:**
- `true` si se actualizó exitosamente
- `false` si hubo error

**Comportamiento:**
- Cambia estado a `updating`
- Actualiza en el backend
- Actualiza en el historial local
- Recarga estadísticas

**Ejemplo:**
```dart
// Actualizar solo duración
final exito = await workoutsProvider.actualizarEntrenamiento(
  id: 123,
  duracionMinutos: 60,
);

// Actualizar múltiples campos
await workoutsProvider.actualizarEntrenamiento(
  id: 123,
  duracionMinutos: 60,
  notas: 'Actualizado: agregué cardio',
  completado: true,
);
```

#### 4. eliminarEntrenamiento()
```dart
Future<bool> eliminarEntrenamiento(int id)
```

Elimina un entrenamiento.

**Parámetros:**
- `id` (int, required): ID del entrenamiento a eliminar

**Retorno:**
- `true` si se eliminó exitosamente
- `false` si hubo error

**Ejemplo:**
```dart
final exito = await workoutsProvider.eliminarEntrenamiento(123);
```

#### 5. actualizarFiltros()
```dart
Future<void> actualizarFiltros({
  int? limite,
  String? fechaDesde,
  String? fechaHasta,
  int? rutinaId,
})
```

Actualiza los filtros de búsqueda y recarga automáticamente.

**Parámetros:**
- `limite` (int, optional): Nuevo límite de registros
- `fechaDesde` (String, optional): Nueva fecha desde (YYYY-MM-DD)
- `fechaHasta` (String, optional): Nueva fecha hasta (YYYY-MM-DD)
- `rutinaId` (int, optional): Filtrar por rutina específica

**Ejemplo:**
```dart
// Filtrar entrenamientos de rutina 5 en enero
await workoutsProvider.actualizarFiltros(
  rutinaId: 5,
  fechaDesde: '2024-01-01',
  fechaHasta: '2024-01-31',
);
```

#### 6. cambiarPeriodoEstadisticas()
```dart
Future<void> cambiarPeriodoEstadisticas(String periodo)
```

Cambia el periodo de las estadísticas y las recarga.

**Parámetros:**
- `periodo` (String): 'semana', 'mes', 'año', 'total'

**Comportamiento:**
- Valida que el periodo sea diferente al actual
- Actualiza `_periodoEstadisticas`
- Recarga estadísticas con nuevo periodo

**Ejemplo:**
```dart
// Ver estadísticas de la semana
await workoutsProvider.cambiarPeriodoEstadisticas('semana');

// Ver estadísticas totales
await workoutsProvider.cambiarPeriodoEstadisticas('total');
```

#### 7. limpiarFiltros()
```dart
Future<void> limpiarFiltros()
```

Limpia todos los filtros y recarga con valores por defecto.

**Ejemplo:**
```dart
await workoutsProvider.limpiarFiltros();
```

#### 8. refresh()
```dart
Future<void> refresh()
```

Recarga historial y estadísticas forzadamente.

#### 9. clearError()
```dart
void clearError()
```

Limpia el mensaje de error y vuelve al estado anterior.

---

## 🎯 Integración con la UI

### Registro en MultiProvider

Agregar los providers en `main.dart`:

```dart
import 'package:provider/provider.dart';
import 'features/progress/providers/progress_provider.dart';
import 'features/progress/providers/workouts_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
        ChangeNotifierProvider(create: (_) => WorkoutsProvider()),
        // ... otros providers
      ],
      child: const MyApp(),
    ),
  );
}
```

### Uso en Widgets

#### Ejemplo 1: Cargar y Mostrar Progreso

```dart
class ProgressScreen extends StatefulWidget {
  @override
  _ProgressScreenState createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  @override
  void initState() {
    super.initState();
    // Cargar datos al iniciar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProgressProvider>().cargarHistorial();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mi Progreso')),
      body: Consumer<ProgressProvider>(
        builder: (context, provider, child) {
          // Mostrar loader mientras carga
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          // Mostrar error si hay
          if (provider.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.errorMessage ?? 'Error desconocido'),
                  ElevatedButton(
                    onPressed: () => provider.refresh(),
                    child: Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          // Mostrar mensaje si no hay datos
          if (!provider.hasData) {
            return Center(
              child: Text('No hay mediciones registradas'),
            );
          }

          // Mostrar lista de mediciones
          return RefreshIndicator(
            onRefresh: provider.refresh,
            child: ListView.builder(
              itemCount: provider.historial.length,
              itemBuilder: (context, index) {
                final medicion = provider.historial[index];
                return ListTile(
                  title: Text('${medicion.peso} kg'),
                  subtitle: Text(medicion.fechaMedicion),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () async {
                      final confirmar = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Eliminar medición'),
                          content: Text('¿Estás seguro?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: Text('Cancelar'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: Text('Eliminar'),
                            ),
                          ],
                        ),
                      );

                      if (confirmar == true) {
                        await provider.eliminarProgreso(medicion.id);
                      }
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _mostrarDialogoNuevaMedicion(context),
        child: Icon(Icons.add),
      ),
    );
  }

  void _mostrarDialogoNuevaMedicion(BuildContext context) {
    final pesoController = TextEditingController();
    final notasController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Nueva Medición'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: pesoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Peso (kg)',
                hintText: '75.5',
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: notasController,
              decoration: InputDecoration(
                labelText: 'Notas (opcional)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              final peso = double.tryParse(pesoController.text);
              if (peso == null) {
                // Mostrar error
                return;
              }

              Navigator.pop(context);

              final exito = await context.read<ProgressProvider>().registrarProgreso(
                peso: peso,
                notas: notasController.text.isEmpty ? null : notasController.text,
              );

              if (exito) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Medición registrada')),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Error: ${context.read<ProgressProvider>().errorMessage}'),
                  ),
                );
              }
            },
            child: Text('Guardar'),
          ),
        ],
      ),
    );
  }
}
```

#### Ejemplo 2: Estadísticas de Entrenamientos

```dart
class WorkoutStatsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutsProvider>(
      builder: (context, provider, child) {
        if (!provider.hasEstadisticas) {
          return Text('Sin estadísticas disponibles');
        }

        final stats = provider.estadisticas!;

        return Column(
          children: [
            // Selector de periodo
            SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'semana', label: Text('Semana')),
                ButtonSegment(value: 'mes', label: Text('Mes')),
                ButtonSegment(value: 'año', label: Text('Año')),
                ButtonSegment(value: 'total', label: Text('Total')),
              ],
              selected: {provider.periodoEstadisticas},
              onSelectionChanged: (selection) {
                provider.cambiarPeriodoEstadisticas(selection.first);
              },
            ),
            SizedBox(height: 16),

            // Estadísticas
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total: ${stats.resumen.total} entrenamientos',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 8),
                    Text('Completados: ${stats.resumen.completados}'),
                    Text('Incompletos: ${stats.resumen.incompletos}'),
                    Text('Tiempo total: ${stats.resumen.tiempoTotal} min'),
                    SizedBox(height: 16),
                    if (stats.rutinaMasUsada != null) ...[
                      Text('Rutina favorita:'),
                      Text(
                        stats.rutinaMasUsada!.rutinaNombre,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text('Usada ${stats.rutinaMasUsada!.veces} veces'),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
```

#### Ejemplo 3: Filtros de Búsqueda

```dart
class WorkoutFiltersWidget extends StatefulWidget {
  @override
  _WorkoutFiltersWidgetState createState() => _WorkoutFiltersWidgetState();
}

class _WorkoutFiltersWidgetState extends State<WorkoutFiltersWidget> {
  final _fechaDesdeController = TextEditingController();
  final _fechaHastaController = TextEditingController();
  int? _rutinaIdSeleccionada;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _fechaDesdeController,
          decoration: InputDecoration(
            labelText: 'Desde',
            hintText: '2024-01-01',
          ),
        ),
        TextField(
          controller: _fechaHastaController,
          decoration: InputDecoration(
            labelText: 'Hasta',
            hintText: '2024-01-31',
          ),
        ),
        // Dropdown para seleccionar rutina
        DropdownButton<int>(
          value: _rutinaIdSeleccionada,
          hint: Text('Seleccionar rutina'),
          items: [
            DropdownMenuItem(value: null, child: Text('Todas')),
            DropdownMenuItem(value: 1, child: Text('Rutina 1')),
            DropdownMenuItem(value: 2, child: Text('Rutina 2')),
          ],
          onChanged: (value) {
            setState(() => _rutinaIdSeleccionada = value);
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                context.read<WorkoutsProvider>().actualizarFiltros(
                  fechaDesde: _fechaDesdeController.text.isEmpty 
                    ? null 
                    : _fechaDesdeController.text,
                  fechaHasta: _fechaHastaController.text.isEmpty 
                    ? null 
                    : _fechaHastaController.text,
                  rutinaId: _rutinaIdSeleccionada,
                );
              },
              child: Text('Aplicar Filtros'),
            ),
            TextButton(
              onPressed: () {
                _fechaDesdeController.clear();
                _fechaHastaController.clear();
                setState(() => _rutinaIdSeleccionada = null);
                context.read<WorkoutsProvider>().limpiarFiltros();
              },
              child: Text('Limpiar'),
            ),
          ],
        ),
      ],
    );
  }
}
```

---

## 🔄 Flujo de Datos

### ProgressProvider

```
1. Usuario abre pantalla de progreso
   ↓
2. initState() llama cargarHistorial()
   ↓
3. Provider cambia estado a loading
   ↓
4. ProgresoService.getHistorialProgreso()
   ↓
5. ApiClient hace GET /api/usuarios/progreso
   ↓
6. Respuesta parseada a List<Progreso>
   ↓
7. Provider actualiza historial y estado a loaded
   ↓
8. Consumer reconstruye widget
   ↓
9. UI muestra lista de mediciones
```

### WorkoutsProvider

```
1. Usuario registra nuevo entrenamiento
   ↓
2. Provider.registrarEntrenamiento()
   ↓
3. Provider cambia estado a saving
   ↓
4. EntrenamientosService.registrarEntrenamiento()
   ↓
5. ApiClient hace POST /api/usuarios/entrenamientos
   ↓
6. Respuesta parseada a Entrenamiento
   ↓
7. Provider inserta al inicio del historial
   ↓
8. Provider recarga estadísticas en background
   ↓
9. Provider cambia estado a loaded
   ↓
10. Consumer reconstruye widget
   ↓
11. UI muestra nuevo entrenamiento
```

---

## ⚠️ Manejo de Errores

### Estrategia General

Ambos providers implementan la misma estrategia de manejo de errores:

1. **Captura de Excepciones**
   - `AppException`: Errores controlados del servicio
   - `Exception`: Errores inesperados

2. **Comunicación con UI**
   - Almacena mensaje en `errorMessage`
   - Cambia estado a `error`
   - UI puede mostrar el error con `Consumer`

3. **Recuperación Automática**
   - Después de 3 segundos, vuelve a estado anterior
   - Si hay datos previos → `loaded`
   - Si no hay datos → `initial`

4. **Limpieza Manual**
   - UI puede llamar `clearError()` después de mostrar el mensaje

### Ejemplo de Manejo en UI

```dart
Consumer<ProgressProvider>(
  builder: (context, provider, child) {
    // Escuchar errores
    if (provider.hasError && provider.errorMessage != null) {
      // Mostrar SnackBar
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.errorMessage!),
            action: SnackBarAction(
              label: 'OK',
              onPressed: () => provider.clearError(),
            ),
          ),
        );
      });
    }

    return /* tu widget */;
  },
)
```

---

## 📊 Logging

Ambos providers usan `AppLogger` para logging detallado:

### Niveles de Log

- **Info (i)**: Operaciones importantes
  ```dart
  AppLogger.i('📈 ProgressProvider: Cargando historial...');
  AppLogger.i('✅ ProgressProvider: 15 mediciones cargadas');
  ```

- **Debug (d)**: Información de depuración
  ```dart
  AppLogger.d('🔄 ProgressProvider: Estado cambiado a: loading');
  AppLogger.d('📊 ProgressProvider: 15 registros obtenidos');
  ```

- **Warning (w)**: Advertencias
  ```dart
  AppLogger.w('⚠️ ProgressProvider: No hay suficientes datos para estadísticas');
  ```

- **Error (e)**: Errores
  ```dart
  AppLogger.e('❌ ProgressProvider: Error cargando historial', error, stackTrace);
  ```

---

## 🎯 Mejores Prácticas

### 1. Inicialización de Datos

```dart
@override
void initState() {
  super.initState();
  // Usar addPostFrameCallback para evitar llamar durante build
  WidgetsBinding.instance.addPostFrameCallback((_) {
    context.read<ProgressProvider>().cargarHistorial();
  });
}
```

### 2. Uso de Consumer vs Provider.of

```dart
// ✅ CORRECTO: Consumer para escuchar cambios
Consumer<ProgressProvider>(
  builder: (context, provider, child) {
    return Text('Peso: ${provider.ultimaMedicion?.peso}');
  },
)

// ✅ CORRECTO: read() para llamar métodos sin escuchar
ElevatedButton(
  onPressed: () {
    context.read<ProgressProvider>().registrarProgreso(peso: 75);
  },
  child: Text('Guardar'),
)

// ❌ INCORRECTO: watch() en callbacks
ElevatedButton(
  onPressed: () {
    context.watch<ProgressProvider>().registrarProgreso(peso: 75);
  },
)
```

### 3. RefreshIndicator

```dart
RefreshIndicator(
  onRefresh: () => context.read<ProgressProvider>().refresh(),
  child: ListView(...),
)
```

### 4. Manejo de Loading States

```dart
if (provider.isSaving) {
  // Mostrar progress indicator en botón
  return ElevatedButton(
    onPressed: null,
    child: CircularProgressIndicator(),
  );
}

return ElevatedButton(
  onPressed: () => provider.registrarProgreso(...),
  child: Text('Guardar'),
);
```

---

## ✅ Checklist de Implementación

- [x] ProgressProvider implementado con ChangeNotifier
- [x] WorkoutsProvider implementado con ChangeNotifier
- [x] Estados claramente definidos (enum)
- [x] Getters de utilidad para UI
- [x] Manejo de errores robusto
- [x] Logging completo con AppLogger
- [x] Recuperación automática de errores
- [x] Métodos CRUD completos
- [x] Soporte para filtros de búsqueda
- [x] Recarga automática de estadísticas
- [x] Integración con servicios (Singleton)
- [x] Documentación completa con ejemplos
- [x] Cero errores de compilación

---

## 📝 Notas de Implementación

1. **Patrón Singleton en Servicios**
   - Ambos providers usan instancias singleton de servicios
   - No es necesario inyección de dependencias manual

2. **Estadísticas en Segundo Plano**
   - Después de crear/actualizar/eliminar, se recargan estadísticas
   - No bloquea la operación principal
   - No muestra errores si fallan estadísticas

3. **Auto-limpieza de Estados de Error**
   - Errores se auto-limpian después de 3 segundos
   - UI puede limpiar manualmente con `clearError()`

4. **Optimización de Recargas**
   - `cargarHistorial()` no recarga si ya hay datos
   - Usar `forzarRecarga: true` para refrescar

5. **Gestión de Límites**
   - Si el historial supera el límite, se elimina el último
   - Mantiene memoria controlada en dispositivos móviles

---

**Fase 5.3 y 5.4 completadas exitosamente! 🎉**

