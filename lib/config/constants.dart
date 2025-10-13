/// Constantes globales de la aplicación Black Gym
/// 
/// Este archivo centraliza todas las constantes usadas en la app:
/// - URLs del backend
/// - Timeouts de red
/// - Límites de paginación
/// - Textos constantes
/// - Configuraciones generales

class AppConstants {
  // Prevenir instanciación de esta clase
  AppConstants._();

  // ============================================================================
  // URLs DEL BACKEND
  // ============================================================================
  
  /// URL base del backend en desarrollo (local)
  static const String apiBaseUrlDev = 'http://localhost:3000';
  
  /// URL base del backend en producción
  /// TODO: Actualizar con la URL real cuando se despliegue
  static const String apiBaseUrlProd = 'https://api.blackgym.com';
  
  /// Prefijo de versión de la API
  static const String apiVersion = '/api';
  
  // ============================================================================
  // ENDPOINTS
  // ============================================================================
  
  // Auth
  static const String endpointLogin = '/auth/login';
  static const String endpointRegister = '/auth/register';
  static const String endpointLogout = '/auth/logout';
  
  // Usuarios
  static const String endpointProfile = '/usuarios/perfil';
  static const String endpointUpdateProfile = '/usuarios/perfil';
  static const String endpointUpdateFitness = '/usuarios/fitness';
  static const String endpointChangePassword = '/usuarios/password';
  
  // Productos
  static const String endpointProducts = '/productos';
  static const String endpointProductsSearch = '/productos/buscar';
  static const String endpointCheckStock = '/productos/verificar-stock';
  
  // Categorías
  static const String endpointCategories = '/categorias';
  
  // Órdenes
  static const String endpointOrders = '/ordenes';
  static const String endpointCreateOrder = '/ordenes';
  static const String endpointMyOrders = '/ordenes/usuario';
  
  // Rutinas
  static const String endpointRoutines = '/rutinas';
  static const String endpointGenerateRoutine = '/rutinas/generar';
  static const String endpointSaveRoutine = '/rutinas/guardar';
  
  // Progreso
  static const String endpointProgress = '/progreso';
  static const String endpointProgressStats = '/progreso/estadisticas';
  
  // Entrenamientos
  static const String endpointWorkouts = '/historial-entrenamientos';
  static const String endpointWorkoutStats = '/historial-entrenamientos/estadisticas';
  
  // Recomendaciones
  static const String endpointRecommendations = '/recomendaciones';
  static const String endpointGenerateRecommendations = '/recomendaciones/generar';
  static const String endpointMarkAsViewed = '/recomendaciones/marcar-vista';
  
  // ============================================================================
  // TIMEOUTS DE RED
  // ============================================================================
  
  /// Timeout para requests de conexión (30 segundos)
  static const Duration connectionTimeout = Duration(seconds: 30);
  
  /// Timeout para recibir datos (30 segundos)
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  /// Timeout para enviar datos (30 segundos)
  static const Duration sendTimeout = Duration(seconds: 30);
  
  /// Timeout extendido para operaciones de IA (60 segundos)
  static const Duration aiOperationTimeout = Duration(seconds: 60);
  
  // ============================================================================
  // LÍMITES DE PAGINACIÓN
  // ============================================================================
  
  /// Número de productos por página en la tienda
  static const int productsPerPage = 20;
  
  /// Número de órdenes por página
  static const int ordersPerPage = 10;
  
  /// Número de rutinas por página
  static const int routinesPerPage = 10;
  
  /// Número de entrenamientos por página en historial
  static const int workoutsPerPage = 15;
  
  /// Número de mediciones de progreso por página
  static const int progressPerPage = 20;
  
  /// Número de recomendaciones a mostrar
  static const int recommendationsLimit = 10;
  
  /// Número máximo de productos en búsqueda
  static const int searchResultsLimit = 50;
  
  // ============================================================================
  // CONFIGURACIÓN DE CACHE
  // ============================================================================
  
  /// Duración del cache de productos (30 minutos)
  static const Duration productsCacheDuration = Duration(minutes: 30);
  
  /// Duración del cache de categorías (1 hora)
  static const Duration categoriesCacheDuration = Duration(hours: 1);
  
  /// Duración del cache de perfil (15 minutos)
  static const Duration profileCacheDuration = Duration(minutes: 15);
  
  /// Duración del cache de imágenes (7 días)
  static const Duration imagesCacheDuration = Duration(days: 7);
  
  // ============================================================================
  // LÍMITES DE FORMULARIOS
  // ============================================================================
  
  /// Longitud mínima de contraseña
  static const int minPasswordLength = 6;
  
  /// Longitud máxima de contraseña
  static const int maxPasswordLength = 100;
  
  /// Longitud mínima de nombre
  static const int minNameLength = 2;
  
  /// Longitud máxima de nombre
  static const int maxNameLength = 100;
  
  /// Longitud máxima de descripción
  static const int maxDescriptionLength = 500;
  
  /// Cantidad mínima en carrito
  static const int minCartQuantity = 1;
  
  /// Cantidad máxima en carrito por producto
  static const int maxCartQuantity = 99;
  
  // ============================================================================
  // KEYS DE STORAGE
  // ============================================================================
  
  /// Key para guardar el token JWT
  static const String storageKeyToken = 'auth_token';
  
  /// Key para guardar los datos del usuario
  static const String storageKeyUser = 'user_data';
  
  /// Key para guardar el carrito
  static const String storageKeyCart = 'shopping_cart';
  
  /// Key para guardar preferencias de theme
  static const String storageKeyTheme = 'theme_mode';
  
  /// Key para guardar preferencias de notificaciones
  static const String storageKeyNotifications = 'notifications_enabled';
  
  /// Key para guardar última sincronización
  static const String storageKeyLastSync = 'last_sync';
  
  // ============================================================================
  // TEXTOS CONSTANTES - GENERAL
  // ============================================================================
  
  static const String appName = 'Black Gym';
  static const String appSlogan = 'Tu gimnasio, tu progreso, tu estilo';
  
  // ============================================================================
  // TEXTOS CONSTANTES - ERRORES
  // ============================================================================
  
  static const String errorGeneric = 'Ha ocurrido un error. Por favor, intenta nuevamente.';
  static const String errorNoInternet = 'Sin conexión a internet. Verifica tu conexión.';
  static const String errorTimeout = 'La operación ha tardado demasiado. Intenta nuevamente.';
  static const String errorUnauthorized = 'Sesión expirada. Por favor, inicia sesión nuevamente.';
  static const String errorNotFound = 'Recurso no encontrado.';
  static const String errorServerError = 'Error del servidor. Intenta más tarde.';
  static const String errorInvalidCredentials = 'Email o contraseña incorrectos.';
  static const String errorEmailAlreadyExists = 'Este email ya está registrado.';
  static const String errorInvalidEmail = 'Email inválido.';
  static const String errorPasswordTooShort = 'La contraseña debe tener al menos $minPasswordLength caracteres.';
  static const String errorPasswordsMismatch = 'Las contraseñas no coinciden.';
  static const String errorEmptyCart = 'El carrito está vacío.';
  static const String errorInsufficientStock = 'Stock insuficiente para este producto.';
  
  // ============================================================================
  // TEXTOS CONSTANTES - ÉXITO
  // ============================================================================
  
  static const String successLogin = '¡Bienvenido de nuevo!';
  static const String successRegister = '¡Cuenta creada exitosamente!';
  static const String successOrderCreated = '¡Orden creada exitosamente!';
  static const String successProductAdded = 'Producto agregado al carrito';
  static const String successProfileUpdated = 'Perfil actualizado correctamente';
  static const String successPasswordChanged = 'Contraseña cambiada correctamente';
  static const String successRoutineSaved = 'Rutina guardada exitosamente';
  static const String successWorkoutSaved = 'Entrenamiento registrado';
  static const String successProgressSaved = 'Progreso registrado correctamente';
  
  // ============================================================================
  // TEXTOS CONSTANTES - CONFIRMACIONES
  // ============================================================================
  
  static const String confirmLogout = '¿Estás seguro de que deseas cerrar sesión?';
  static const String confirmDeleteRoutine = '¿Eliminar esta rutina?';
  static const String confirmDeleteWorkout = '¿Eliminar este entrenamiento?';
  static const String confirmDeleteProgress = '¿Eliminar esta medición?';
  static const String confirmClearCart = '¿Vaciar el carrito?';
  static const String confirmDeleteAccount = '¿Estás seguro? Esta acción no se puede deshacer.';
  
  // ============================================================================
  // TEXTOS CONSTANTES - ESTADOS VACÍOS
  // ============================================================================
  
  static const String emptyCart = 'Tu carrito está vacío';
  static const String emptyOrders = 'No tienes órdenes aún';
  static const String emptyRoutines = 'No tienes rutinas guardadas';
  static const String emptyWorkouts = 'No hay entrenamientos registrados';
  static const String emptyProgress = 'No hay mediciones registradas';
  static const String emptyRecommendations = 'No hay recomendaciones disponibles';
  static const String emptySearchResults = 'No se encontraron resultados';
  
  // ============================================================================
  // TEXTOS CONSTANTES - BOTONES
  // ============================================================================
  
  static const String btnLogin = 'Iniciar Sesión';
  static const String btnRegister = 'Registrarse';
  static const String btnLogout = 'Cerrar Sesión';
  static const String btnSave = 'Guardar';
  static const String btnCancel = 'Cancelar';
  static const String btnDelete = 'Eliminar';
  static const String btnEdit = 'Editar';
  static const String btnAdd = 'Agregar';
  static const String btnRemove = 'Quitar';
  static const String btnConfirm = 'Confirmar';
  static const String btnContinue = 'Continuar';
  static const String btnRetry = 'Reintentar';
  static const String btnBack = 'Volver';
  static const String btnAddToCart = 'Agregar al Carrito';
  static const String btnCheckout = 'Proceder al Pago';
  static const String btnGenerateRoutine = 'Generar Rutina con IA';
  static const String btnSaveRoutine = 'Guardar Rutina';
  static const String btnRegisterWorkout = 'Registrar Entrenamiento';
  static const String btnRegisterProgress = 'Registrar Progreso';
  
  // ============================================================================
  // OBJETIVOS FITNESS
  // ============================================================================
  
  static const List<String> fitnessGoals = [
    'Ganar masa muscular',
    'Perder peso',
    'Mantener forma',
    'Aumentar resistencia',
    'Mejorar flexibilidad',
    'Definición muscular',
  ];
  
  // ============================================================================
  // NIVELES DE EXPERIENCIA
  // ============================================================================
  
  static const List<String> experienceLevels = [
    'Principiante',
    'Intermedio',
    'Avanzado',
    'Experto',
  ];
  
  // ============================================================================
  // INTENSIDADES DE ENTRENAMIENTO
  // ============================================================================
  
  static const List<String> workoutIntensities = [
    'Baja',
    'Media',
    'Alta',
    'Muy Alta',
  ];
  
  // ============================================================================
  // ESTADOS DE ÓRDENES
  // ============================================================================
  
  static const String orderStatusPending = 'pendiente';
  static const String orderStatusProcessing = 'en_proceso';
  static const String orderStatusShipped = 'enviado';
  static const String orderStatusDelivered = 'entregado';
  static const String orderStatusCancelled = 'cancelado';
  
  // ============================================================================
  // CONFIGURACIÓN DE ANIMACIONES
  // ============================================================================
  
  /// Duración de animaciones cortas
  static const Duration animationDurationShort = Duration(milliseconds: 200);
  
  /// Duración de animaciones normales
  static const Duration animationDurationNormal = Duration(milliseconds: 300);
  
  /// Duración de animaciones largas
  static const Duration animationDurationLong = Duration(milliseconds: 500);
  
  /// Delay para debounce en búsquedas
  static const Duration searchDebounceDelay = Duration(milliseconds: 500);
  
  // ============================================================================
  // CONFIGURACIÓN DE UI
  // ============================================================================
  
  /// Border radius estándar
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusExtraLarge = 24.0;
  
  /// Espaciado estándar
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingExtraLarge = 32.0;
  
  /// Tamaños de iconos
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeExtraLarge = 48.0;
  
  // ============================================================================
  // REGEX PATTERNS
  // ============================================================================
  
  /// Pattern para validar email
  static const String emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  
  /// Pattern para validar teléfono (formato mexicano)
  static const String phonePattern = r'^\d{10}$';
  
  /// Pattern para validar solo números
  static const String numbersOnlyPattern = r'^[0-9]+$';
  
  /// Pattern para validar decimales
  static const String decimalPattern = r'^\d+\.?\d{0,2}$';
}
