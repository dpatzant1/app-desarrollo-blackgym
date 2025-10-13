/// 🌐 API ENDPOINTS - BLACK GYM
/// 
/// Definición centralizada de todos los endpoints del backend.
/// Alineado con Black_Gym_Backend/server.js

class ApiEndpoints {
  ApiEndpoints._();

  // ============================================================================
  // 🔐 AUTENTICACIÓN Y USUARIOS
  // ============================================================================

  /// POST - Registrar nuevo usuario
  /// Body: {nombre, email, password, objetivo?, peso?, altura?}
  /// Response: {success, data: {usuario, token}}
  static const String registro = '/usuarios/registro';

  /// POST - Iniciar sesión
  /// Body: {email, password}
  /// Response: {success, data: {usuario, token}}
  static const String login = '/usuarios/login';

  /// GET - Obtener perfil del usuario autenticado
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, data: Usuario}
  static const String perfil = '/usuarios/perfil';

  /// PUT - Actualizar perfil (nombre, email)
  /// Headers: Authorization: Bearer <token>
  /// Body: {nombre?, email?}
  /// Response: {success, data: Usuario}
  static const String actualizarPerfil = '/usuarios/perfil';

  /// PUT - Actualizar datos fitness (objetivo, peso, altura)
  /// Headers: Authorization: Bearer <token>
  /// Body: {objetivo?, peso?, altura?}
  /// Response: {success, data: Usuario}
  static const String actualizarDatosFitness = '/usuarios/datos-fitness';

  /// PUT - Cambiar contraseña
  /// Headers: Authorization: Bearer <token>
  /// Body: {passwordActual, passwordNueva}
  /// Response: {success, message}
  static const String cambiarPassword = '/usuarios/cambiar-password';

  /// DELETE - Eliminar cuenta
  /// Headers: Authorization: Bearer <token>
  /// Body: {password}
  /// Response: {success, message}
  static const String eliminarCuenta = '/usuarios/cuenta';

  // ============================================================================
  // 🛒 PRODUCTOS Y CATEGORÍAS (Tienda)
  // ============================================================================

  /// GET - Listar productos (público)
  /// Query: ?page=1&limit=20&categoria=id&activo=true
  /// Response: {success, data: Producto[], pagination}
  static const String productos = '/productos';

  /// GET - Buscar productos (público)
  /// Query: ?q=texto&page=1&limit=20
  /// Response: {success, data: Producto[], pagination}
  static const String buscarProductos = '/productos/search';

  /// POST - Verificar stock de múltiples productos (público)
  /// Body: {productos: [{productoId, cantidad}]}
  /// Response: {success, data: {disponible: bool, detalles: []}}
  static const String verificarStock = '/productos/check-stock';

  /// GET - Obtener producto por ID (público)
  /// Response: {success, data: Producto}
  static String productoDetalle(int id) => '/productos/$id';

  /// GET - Listar categorías (público)
  /// Response: {success, data: Categoria[]}
  static const String categorias = '/categorias';

  /// GET - Obtener productos por categoría (público)
  /// Response: {success, data: Producto[]}
  static String productosPorCategoria(int categoriaId) =>
      '/categorias/$categoriaId/productos';

  // ============================================================================
  // 📦 ÓRDENES
  // ============================================================================

  /// POST - Crear orden desde app móvil
  /// Headers: Authorization: Bearer <token>
  /// Body: {nombre, telefono, direccion, productos: [{productoId, cantidad, precio}], total}
  /// Response: {success, data: Orden}
  static const String crearOrden = '/ordenes/usuario';

  /// GET - Historial de órdenes del usuario
  /// Headers: Authorization: Bearer <token>
  /// Query: ?page=1&limit=20&estado=pendiente
  /// Response: {success, data: Orden[], pagination}
  static const String misOrdenes = '/ordenes/usuario/mis-ordenes';

  /// GET - Detalle de orden específica
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, data: OrdenDetalle}
  static String detalleOrden(int id) => '/ordenes/usuario/$id';

  // ============================================================================
  // 💪 RUTINAS CON IA
  // ============================================================================

  /// POST - Generar rutina con IA
  /// Headers: Authorization: Bearer <token>
  /// Body: {experiencia: 'principiante'|'intermedio'|'avanzado'}
  /// Response: {success, data: RutinaGenerada}
  /// Timeout: 60 segundos (operación de IA)
  static const String generarRutinaIA = '/rutinas/generar-ia';

  /// POST - Guardar rutina generada por IA en perfil
  /// Headers: Authorization: Bearer <token>
  /// Body: {nombre, descripcion, nivel, diasSemana, objetivo, duracionSemanas, ejercicios: []}
  /// Response: {success, data: {rutinaId, ejerciciosGuardados}}
  static const String guardarRutinaGenerada = '/rutinas/guardar-generada';

  /// POST - Crear rutina manual
  /// Headers: Authorization: Bearer <token>
  /// Body: {nombre, descripcion, nivel, diasSemana, objetivo, duracionSemanas, activa?}
  /// Response: {success, data: Rutina}
  static const String crearRutina = '/rutinas';

  /// GET - Listar mis rutinas
  /// Headers: Authorization: Bearer <token>
  /// Query: ?activas=true&nivel=principiante
  /// Response: {success, data: Rutina[]}
  static const String misRutinas = '/rutinas';

  /// GET - Obtener rutina por ID con ejercicios
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, data: {rutina, ejercicios: [{dia, ejercicios: []}]}}
  static String detalleRutina(int id) => '/rutinas/$id';

  /// PUT - Actualizar rutina
  /// Headers: Authorization: Bearer <token>
  /// Body: {nombre?, descripcion?, nivel?, activa?}
  /// Response: {success, data: Rutina}
  static String actualizarRutina(int id) => '/rutinas/$id';

  /// DELETE - Eliminar rutina (soft delete)
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, message}
  static String eliminarRutina(int id) => '/rutinas/$id';

  // ============================================================================
  // 🎯 RECOMENDACIONES CON IA
  // ============================================================================

  /// GET - Obtener recomendaciones de productos
  /// Headers: Authorization: Bearer <token>
  /// Query: ?limite=10&soloNoVistas=false
  /// Response: {success, data: Recomendacion[]}
  /// Nota: Genera automáticamente si no hay o son antiguas (>7 días)
  static const String recomendaciones = '/recomendaciones';

  /// POST - Forzar generación de nuevas recomendaciones
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, data: Recomendacion[]}
  /// Timeout: 60 segundos (operación de IA)
  static const String generarRecomendaciones = '/recomendaciones/generar';

  /// GET - Estadísticas de recomendaciones
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, data: {total, vistas, pendientes, ultimaGeneracion}}
  static const String estadisticasRecomendaciones =
      '/recomendaciones/estadisticas';

  /// PUT - Marcar recomendación como vista
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, message}
  static String marcarRecomendacionVista(int id) => '/recomendaciones/$id/vista';

  // ============================================================================
  // 📈 PROGRESO FÍSICO
  // ============================================================================

  /// POST - Registrar medición de progreso
  /// Headers: Authorization: Bearer <token>
  /// Body: {peso?, altura?, grasaCorporal?, masaMuscular?, cintura?, pecho?, brazos?, piernas?, notas?, fecha?}
  /// Response: {success, data: Progreso}
  static const String registrarProgreso = '/progreso';

  /// GET - Historial de progreso
  /// Headers: Authorization: Bearer <token>
  /// Query: ?limite=50&fechaDesde=2024-01-01&fechaHasta=2024-12-31
  /// Response: {success, data: Progreso[]}
  static const String historialProgreso = '/progreso';

  /// GET - Estadísticas de progreso
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, data: EstadisticasProgreso}
  static const String estadisticasProgreso = '/progreso/estadisticas';

  /// GET - Última medición de progreso
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, data: Progreso}
  static const String ultimoProgreso = '/progreso/ultimo';

  /// DELETE - Eliminar medición de progreso
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, message}
  static String eliminarProgreso(int id) => '/progreso/$id';

  // ============================================================================
  // 🏋️ HISTORIAL DE ENTRENAMIENTOS
  // ============================================================================

  /// POST - Registrar entrenamiento
  /// Headers: Authorization: Bearer <token>
  /// Body: {rutinaId?, duracionMinutos, caloriasQuemadas?, intensidad, notas?, fecha?}
  /// Response: {success, data: Entrenamiento}
  static const String registrarEntrenamiento = '/entrenamientos';

  /// GET - Historial de entrenamientos
  /// Headers: Authorization: Bearer <token>
  /// Query: ?limite=50&fechaDesde=2024-01-01&fechaHasta=2024-12-31&rutinaId=1&intensidad=alta
  /// Response: {success, data: Entrenamiento[]}
  static const String historialEntrenamientos = '/entrenamientos';

  /// GET - Estadísticas de entrenamientos
  /// Headers: Authorization: Bearer <token>
  /// Query: ?periodo=semana|mes|año|total
  /// Response: {success, data: EstadisticasEntrenamientos}
  static const String estadisticasEntrenamientos = '/entrenamientos/estadisticas';

  /// PUT - Actualizar entrenamiento
  /// Headers: Authorization: Bearer <token>
  /// Body: {duracionMinutos?, caloriasQuemadas?, intensidad?, notas?}
  /// Response: {success, data: Entrenamiento}
  static String actualizarEntrenamiento(int id) => '/entrenamientos/$id';

  /// DELETE - Eliminar entrenamiento
  /// Headers: Authorization: Bearer <token>
  /// Response: {success, message}
  static String eliminarEntrenamiento(int id) => '/entrenamientos/$id';

  // ============================================================================
  // 🏥 HEALTH Y DIAGNÓSTICO
  // ============================================================================

  /// GET - Estado del servidor (público)
  /// Response: {success, data: {status, timestamp, database: {connected}}}
  static const String health = '/health';

  /// GET - Información de la base de datos (público)
  /// Response: {success, data: {tables, version}}
  static const String databaseInfo = '/database-info';

  // ============================================================================
  // 🔧 HELPERS
  // ============================================================================

  /// Construir URL con query parameters
  /// 
  /// Ejemplo:
  /// ```dart
  /// final url = ApiEndpoints.buildUrl(
  ///   ApiEndpoints.productos,
  ///   queryParameters: {'page': '1', 'limit': '20'},
  /// );
  /// // Result: /productos?page=1&limit=20
  /// ```
  static String buildUrl(String endpoint, {Map<String, String>? queryParameters}) {
    if (queryParameters == null || queryParameters.isEmpty) {
      return endpoint;
    }

    final uri = Uri(path: endpoint, queryParameters: queryParameters);
    return uri.toString();
  }

  /// Obtener todos los endpoints como mapa (útil para debugging)
  static Map<String, String> getAllEndpoints() {
    return {
      // Autenticación
      'registro': registro,
      'login': login,
      'perfil': perfil,
      'actualizarPerfil': actualizarPerfil,
      'actualizarDatosFitness': actualizarDatosFitness,
      'cambiarPassword': cambiarPassword,
      'eliminarCuenta': eliminarCuenta,

      // Productos
      'productos': productos,
      'buscarProductos': buscarProductos,
      'verificarStock': verificarStock,
      'categorias': categorias,

      // Órdenes
      'crearOrden': crearOrden,
      'misOrdenes': misOrdenes,

      // Rutinas
      'generarRutinaIA': generarRutinaIA,
      'guardarRutinaGenerada': guardarRutinaGenerada,
      'crearRutina': crearRutina,
      'misRutinas': misRutinas,

      // Recomendaciones
      'recomendaciones': recomendaciones,
      'generarRecomendaciones': generarRecomendaciones,
      'estadisticasRecomendaciones': estadisticasRecomendaciones,

      // Progreso
      'registrarProgreso': registrarProgreso,
      'historialProgreso': historialProgreso,
      'estadisticasProgreso': estadisticasProgreso,
      'ultimoProgreso': ultimoProgreso,

      // Entrenamientos
      'registrarEntrenamiento': registrarEntrenamiento,
      'historialEntrenamientos': historialEntrenamientos,
      'estadisticasEntrenamientos': estadisticasEntrenamientos,

      // Health
      'health': health,
      'databaseInfo': databaseInfo,
    };
  }
}
