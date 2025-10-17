# 📈 MODELOS DE PROGRESO Y ENTRENAMIENTOS

## ✅ COMPLETADO - FASE 5.1

Esta carpeta contiene los modelos para el módulo de progreso físico y tracking de entrenamientos de Black Gym.

---

## 📦 MODELOS IMPLEMENTADOS

### 1. **Progreso** (`progreso.dart`) ✅

**Descripción:** Representa una medición de progreso físico del usuario.

**Campos:**
- `id` (int) - ID único del registro
- `usuarioId` (int) - ID del usuario
- `peso` (double) - Peso en kilogramos
- `notas` (String?) - Notas opcionales
- `fechaMedicion` (DateTime) - Fecha de la medición

**Getters útiles:**
- `tieneNotas` - Verifica si tiene notas
- `fechaFormateada` - Fecha en formato DD/MM/YYYY

**Ejemplo de uso:**
```dart
final progreso = Progreso(
  id: 1,
  usuarioId: 10,
  peso: 75.5,
  notas: 'Me siento con más energía',
  fechaMedicion: DateTime.now(),
);

print(progreso.fechaFormateada); // "14/10/2025"
print(progreso.tieneNotas); // true
```

---

### 2. **Entrenamiento** (`entrenamiento.dart`) ✅

**Descripción:** Representa una sesión de entrenamiento completada.

**Campos:**
- `id` (int) - ID único del entrenamiento
- `usuarioId` (int) - ID del usuario
- `rutinaId` (int?) - ID de la rutina (opcional)
- `rutinaNombre` (String?) - Nombre de la rutina
- `rutinaDescripcion` (String?) - Descripción de la rutina
- `duracionMinutos` (int) - Duración en minutos
- `notas` (String?) - Notas opcionales
- `fechaEntrenamiento` (DateTime) - Fecha del entrenamiento
- `completado` (bool) - Si fue completado (default: true)

**Getters útiles:**
- `tieneRutina` - Verifica si está asociado a una rutina
- `tieneNotas` - Verifica si tiene notas
- `duracionFormateada` - Duración en formato "1h 30min" o "45min"
- `fechaFormateada` - Fecha en formato DD/MM/YYYY
- `titulo` - Nombre de la rutina o "Entrenamiento libre"

**Ejemplo de uso:**
```dart
final entrenamiento = Entrenamiento(
  id: 1,
  usuarioId: 10,
  rutinaId: 5,
  rutinaNombre: 'Full Body',
  duracionMinutos: 90,
  notas: 'Aumenté 5kg en sentadilla',
  fechaEntrenamiento: DateTime.now(),
  completado: true,
);

print(entrenamiento.titulo); // "Full Body"
print(entrenamiento.duracionFormateada); // "1h 30min"
print(entrenamiento.tieneRutina); // true
```

---

### 3. **EstadisticasProgreso** (`estadisticas_progreso.dart`) ✅

**Descripción:** Estadísticas calculadas del progreso físico del usuario.

**Estructura:**
```dart
EstadisticasProgreso
  ├─ comparacion (ComparacionProgreso)
  │   ├─ inicial (MedicionProgreso)
  │   │   ├─ peso
  │   │   └─ fecha
  │   ├─ actual (MedicionProgreso)
  │   │   ├─ peso
  │   │   └─ fecha
  │   └─ diferencias (DiferenciasProgreso)
  │       └─ peso
  └─ estadisticas (EstadisticasGeneralesProgreso)
      ├─ totalRegistros
      ├─ pesoPromedio
      ├─ pesoMinimo
      ├─ pesoMaximo
      ├─ diasSeguimiento
      └─ frecuenciaRegistro
```

**Getters útiles de DiferenciasProgreso:**
- `aumento` - Verifica si aumentó de peso
- `disminuyo` - Verifica si bajó de peso
- `mantuvo` - Verifica si se mantuvo igual
- `descripcion` - Texto descriptivo del cambio

**Getters útiles de EstadisticasGeneralesProgreso:**
- `rangoPeso` - Diferencia entre peso máximo y mínimo

**Ejemplo de uso:**
```dart
final stats = EstadisticasProgreso(
  comparacion: ComparacionProgreso(
    inicial: MedicionProgreso(peso: 80.0, fecha: DateTime(2024, 1, 1)),
    actual: MedicionProgreso(peso: 75.0, fecha: DateTime(2024, 10, 14)),
    diferencias: DiferenciasProgreso(peso: -5.0),
  ),
  estadisticas: EstadisticasGeneralesProgreso(
    totalRegistros: 30,
    pesoPromedio: 77.5,
    pesoMinimo: 75.0,
    pesoMaximo: 80.0,
    diasSeguimiento: 287,
    frecuenciaRegistro: '0.10',
  ),
);

print(stats.comparacion.diferencias.descripcion); // "Bajó 5.00 kg"
print(stats.estadisticas.rangoPeso); // 5.0
```

---

### 4. **EstadisticasEntrenamientos** (`estadisticas_entrenamientos.dart`) ✅

**Descripción:** Estadísticas calculadas de los entrenamientos para un periodo.

**Estructura:**
```dart
EstadisticasEntrenamientos
  ├─ periodo (String: "semana"|"mes"|"año"|"total")
  ├─ resumen (ResumenEntrenamientos)
  │   ├─ totalEntrenamientos
  │   ├─ totalHoras
  │   ├─ totalMinutos
  │   ├─ duracionPromedioMinutos
  │   ├─ entrenamientosCompletados
  │   ├─ entrenamientosIncompletos
  │   ├─ diasActivos
  │   ├─ rachaActualDias
  │   └─ frecuenciaSemanal
  ├─ rutinasMasUsadas (List<RutinaMasUsada>)
  │   └─ [id, nombre, vecesRealizada, duracionPromedio]
  └─ fechas (FechasEntrenamientos)
      ├─ primerEntrenamiento
      └─ ultimoEntrenamiento
```

**Getters útiles de ResumenEntrenamientos:**
- `porcentajeCompletitud` - % de entrenamientos completados
- `tieneRacha` - Verifica si tiene racha activa

**Getters útiles de FechasEntrenamientos:**
- `diasDesdeInicio` - Días desde el primer entrenamiento
- `diasDesdeUltimo` - Días desde el último entrenamiento

**Ejemplo de uso:**
```dart
final stats = EstadisticasEntrenamientos(
  periodo: 'mes',
  resumen: ResumenEntrenamientos(
    totalEntrenamientos: 20,
    totalHoras: '30.00',
    totalMinutos: 1800,
    duracionPromedioMinutos: '90.00',
    entrenamientosCompletados: 18,
    entrenamientosIncompletos: 2,
    diasActivos: 15,
    rachaActualDias: 5,
    frecuenciaSemanal: '4.67',
  ),
  rutinasMasUsadas: [
    RutinaMasUsada(
      id: 1,
      nombre: 'Full Body',
      vecesRealizada: 10,
      duracionPromedio: '90.00',
    ),
  ],
  fechas: FechasEntrenamientos(
    primerEntrenamiento: DateTime(2024, 9, 14),
    ultimoEntrenamiento: DateTime(2024, 10, 14),
  ),
);

print(stats.resumen.porcentajeCompletitud); // 90.0
print(stats.resumen.tieneRacha); // true
print(stats.fechas.diasDesdeInicio); // 30
```

---

## 🔗 RELACIÓN CON EL BACKEND

Estos modelos están alineados con los siguientes endpoints del backend:

### **Progreso:**
- `POST /progreso` - Registrar progreso
- `GET /progreso` - Historial de progreso
- `GET /progreso/estadisticas` - Estadísticas de progreso
- `GET /progreso/ultimo` - Última medición
- `DELETE /progreso/:id` - Eliminar progreso

### **Entrenamientos:**
- `POST /entrenamientos` - Registrar entrenamiento
- `GET /entrenamientos` - Historial de entrenamientos
- `GET /entrenamientos/estadisticas` - Estadísticas de entrenamientos
- `PUT /entrenamientos/:id` - Actualizar entrenamiento
- `DELETE /entrenamientos/:id` - Eliminar entrenamiento

**Ver:** `lib/core/network/api_endpoints.dart` para URLs completas

---

## 📚 JSON SERIALIZATION

Todos los modelos usan `json_serializable` para serialización automática:

```dart
// De JSON a Dart
final progreso = Progreso.fromJson(jsonData);

// De Dart a JSON
final json = progreso.toJson();
```

**Archivos generados:**
- `progreso.g.dart`
- `entrenamiento.g.dart`
- `estadisticas_progreso.g.dart`
- `estadisticas_entrenamientos.g.dart`

**Regenerar archivos .g.dart:**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 🎨 CONVENCIONES USADAS

1. ✅ **Nombres de clases:** PascalCase (ej: `Progreso`, `Entrenamiento`)
2. ✅ **Nombres de archivos:** snake_case (ej: `progreso.dart`, `estadisticas_progreso.dart`)
3. ✅ **Campos privados del backend:** snake_case con `@JsonKey(name: 'campo_snake')`
4. ✅ **Campos públicos Dart:** camelCase (ej: `usuarioId`, `duracionMinutos`)
5. ✅ **Constantes:** Usar `const` constructors cuando sea posible
6. ✅ **Documentación:** Comentarios `///` en todas las clases y campos importantes
7. ✅ **Immutability:** Todos los modelos son inmutables con `final` fields
8. ✅ **Nullable fields:** Usar `?` para campos opcionales del backend

---

## 🔄 PRÓXIMOS PASOS

**FASE 5.2:** Servicios de Progreso y Entrenamientos
- [ ] `shared/services/progreso_service.dart`
- [ ] `shared/services/entrenamientos_service.dart`

**FASE 5.3:** Providers
- [ ] `features/progress/providers/progress_provider.dart`
- [ ] `features/progress/providers/workouts_provider.dart`

**FASE 5.4+:** UI (Pantallas y widgets)

---

## 📝 NOTAS IMPORTANTES

- **Todos los modelos están completamente documentados** con ejemplos de uso
- **Getters útiles** implementados para facilitar el trabajo en la UI
- **Alineados 100% con el backend** (campos, tipos, nombres)
- **Seguimiento del patrón** establecido en `user.dart` y `auth_response.dart`
- **Sin tests** según instrucciones del usuario
- **Archivos .g.dart generados** y funcionando correctamente

---

**Fecha de creación:** 14 de octubre de 2025  
**Estado:** ✅ COMPLETADO  
**Fase:** 5.1 - Modelos de Progreso  
**Siguiente:** 5.2 - Servicios de Progreso
