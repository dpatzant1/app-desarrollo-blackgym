// 🚀 BLACK GYM - CONFIGURACIÓN DE RUTAS
// Sistema de navegación con GoRouter y guards de autenticación

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/storage/secure_storage.dart';
import '../core/utils/logger.dart';
import '../core/navigation/navigation_service.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/profile/screens/edit_profile_screen.dart';
import '../features/profile/screens/edit_fitness_screen.dart';
import '../features/profile/screens/change_password_screen.dart';
import '../features/profile/screens/settings_screen.dart';
import '../features/profile/screens/about_screen.dart';

/// 📱 RUTAS DE LA APLICACIÓN
///
/// Sistema de navegación declarativa con GoRouter que incluye:
/// - Rutas públicas (splash, login, register)
/// - Rutas protegidas (home y módulos principales)
/// - Guards de autenticación automáticos
/// - Redirecciones inteligentes basadas en estado de sesión
class AppRoutes {
  // ==================== NOMBRES DE RUTAS ====================

  /// Ruta inicial - Splash screen
  static const String splash = '/splash';

  /// Ruta de inicio de sesión
  static const String login = '/login';

  /// Ruta de registro de usuario
  static const String register = '/register';

  /// Ruta principal - Home (protegida)
  static const String home = '/home';

  // ==================== RUTAS MÓDULO TIENDA ====================

  /// Ruta de tienda principal
  static const String shop = '/shop';

  /// Ruta de detalle de producto
  static const String productDetail = '/shop/product/:id';

  /// Ruta de carrito de compras
  static const String cart = '/cart';

  /// Ruta de checkout
  static const String checkout = '/checkout';

  /// Ruta de confirmación de orden
  static const String orderConfirmation = '/order-confirmation/:orderId';

  /// Ruta de mis órdenes
  static const String myOrders = '/my-orders';

  /// Ruta de detalle de orden
  static const String orderDetail = '/my-orders/:orderId';

  /// Ruta de búsqueda de productos
  static const String search = '/search';

  // ==================== RUTAS MÓDULO RUTINAS ====================

  /// Ruta principal de rutinas
  static const String routines = '/routines';

  /// Ruta de detalle de rutina
  static const String routineDetail = '/routines/:id';

  /// Ruta de generación de rutina con IA
  static const String generateRoutine = '/routines/generate';

  /// Ruta de crear/editar rutina manual
  static const String routineForm = '/routines/form';

  /// Ruta de editar rutina existente
  static const String editRoutine = '/routines/edit/:id';

  // ==================== RUTAS MÓDULO PROGRESO ====================

  /// Ruta principal de progreso
  static const String progress = '/progress';

  /// Ruta de estadísticas detalladas
  static const String progressStats = '/progress/stats';

  // ==================== RUTAS MÓDULO RECOMENDACIONES ====================

  /// Ruta de recomendaciones con IA
  static const String recommendations = '/recommendations';

  // ==================== RUTAS MÓDULO PERFIL ====================

  /// Ruta principal de perfil
  static const String profile = '/profile';

  /// Ruta de editar perfil
  static const String editProfile = '/profile/edit';

  /// Ruta de editar datos fitness
  static const String editFitness = '/profile/fitness';

  /// Ruta de cambiar contraseña
  static const String changePassword = '/profile/change-password';

  /// Ruta de configuración
  static const String settings = '/settings';

  /// Ruta de acerca de
  static const String about = '/about';

  // ==================== HELPERS DE NAVEGACIÓN ====================

  /// Navegar a ruta por nombre
  static void navigateTo(BuildContext context, String routeName) {
    context.go(routeName);
  }

  /// Navegar con parámetros
  static void navigateToNamed(
    BuildContext context,
    String routeName, {
    Map<String, String>? params,
    Map<String, dynamic>? queryParams,
  }) {
    String path = routeName;

    // Reemplazar parámetros en la ruta
    if (params != null) {
      params.forEach((key, value) {
        path = path.replaceAll(':$key', value);
      });
    }

    // Agregar query parameters
    if (queryParams != null && queryParams.isNotEmpty) {
      final query = queryParams.entries
          .map((e) => '${e.key}=${e.value}')
          .join('&');
      path = '$path?$query';
    }

    context.go(path);
  }

  /// Navegar y reemplazar ruta actual
  static void navigateReplace(BuildContext context, String routeName) {
    context.pushReplacement(routeName);
  }

  /// Volver a la ruta anterior
  static void goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      // Si no hay ruta previa, ir a home
      context.go(home);
    }
  }
}

/// 🛡️ CONFIGURACIÓN DE GOROUTER
///
/// Router principal de la aplicación con:
/// - Sistema de redirección automático basado en autenticación
/// - Guards para rutas protegidas
/// - Transiciones personalizadas
/// - Manejo de errores 404
class AppRouter {
  static final SecureStorage _secureStorage = SecureStorage();

  /// Instancia del router configurado
  static final GoRouter router = GoRouter(
    // Navigator key para navegación global
    navigatorKey: NavigationService.instance.navigatorKey,

    // Ruta inicial
    initialLocation: AppRoutes.splash,

    // Debug logs en desarrollo
    debugLogDiagnostics: true,

    // 🔒 GUARD GLOBAL DE AUTENTICACIÓN
    // Se ejecuta antes de cada navegación para verificar permisos
    redirect: (BuildContext context, GoRouterState state) async {
      // Obtener la ruta a la que se quiere navegar
      final String location = state.matchedLocation;

      // Verificar si hay token de sesión guardado
      final String? token = await _secureStorage.read('auth_token');
      final bool isAuthenticated = token != null && token.isNotEmpty;

      AppLogger.d('🔒 Auth Guard:');
      AppLogger.d('   ├─ Ruta destino: $location');
      AppLogger.d('   ├─ Token existe: ${token != null}');
      AppLogger.d('   └─ Autenticado: $isAuthenticated');

      // Lista de rutas públicas (no requieren autenticación)
      final List<String> publicRoutes = [
        AppRoutes.splash,
        AppRoutes.login,
        AppRoutes.register,
      ];

      // Verificar si la ruta es pública
      final bool isPublicRoute = publicRoutes.any(
        (route) => location.startsWith(route),
      );

      // CASO 1: Usuario NO autenticado intentando acceder a ruta protegida
      if (!isAuthenticated && !isPublicRoute) {
        AppLogger.w('⚠️  Acceso denegado a ruta protegida: $location');
        AppLogger.w('   └─ Redirigiendo a /login');
        return AppRoutes.login;
      }

      // CASO 2: Usuario autenticado intentando acceder a login/register
      if (isAuthenticated &&
          (location == AppRoutes.login || location == AppRoutes.register)) {
        AppLogger.i('✅ Usuario ya autenticado en ruta pública');
        AppLogger.i('   └─ Redirigiendo a /home');
        return AppRoutes.home;
      }

      // CASO 3: Splash screen siempre se permite (maneja su propia lógica)
      if (location == AppRoutes.splash) {
        AppLogger.d('🚀 Permitiendo acceso a Splash Screen');
        return null;
      }

      // CASO 4: Permitir navegación normal
      AppLogger.d('✅ Navegación permitida a: $location');
      return null;
    },

    // 🛣️ DEFINICIÓN DE RUTAS
    routes: [
      // ==================== RUTAS PÚBLICAS ====================

      /// SPLASH SCREEN
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          context: context,
          state: state,
          child: const SplashScreen(),
        ),
      ),

      /// LOGIN SCREEN
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: const LoginScreen(),
        ),
      ),

      /// REGISTER SCREEN
      GoRoute(
        path: AppRoutes.register,
        name: 'register',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: const RegisterScreen(),
        ),
      ),

      // ==================== RUTAS PROTEGIDAS ====================

      /// HOME SCREEN (Principal)
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          context: context,
          state: state,
          child: const HomeScreen(),
        ),
      ),

      // ==================== MÓDULO TIENDA ====================

      /// Tienda Principal
      GoRoute(
        path: AppRoutes.shop,
        name: 'shop',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          context: context,
          state: state,
          child: _buildPlaceholderScreen(
            title: 'Tienda',
            subtitle: 'Catálogo de productos',
            icon: Icons.shopping_bag,
            isProtected: true,
          ),
        ),
      ),

      /// Detalle de Producto
      GoRoute(
        path: AppRoutes.productDetail,
        name: 'productDetail',
        pageBuilder: (context, state) {
          final productId = state.pathParameters['id'] ?? '0';
          return _buildPageWithSlideTransition(
            context: context,
            state: state,
            child: _buildPlaceholderScreen(
              title: 'Producto',
              subtitle: 'ID: $productId',
              icon: Icons.shopping_basket,
              isProtected: true,
            ),
          );
        },
      ),

      /// Carrito
      GoRoute(
        path: AppRoutes.cart,
        name: 'cart',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: _buildPlaceholderScreen(
            title: 'Carrito',
            subtitle: 'Tus productos',
            icon: Icons.shopping_cart,
            isProtected: true,
          ),
        ),
      ),

      /// Checkout
      GoRoute(
        path: AppRoutes.checkout,
        name: 'checkout',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: _buildPlaceholderScreen(
            title: 'Checkout',
            subtitle: 'Confirma tu orden',
            icon: Icons.payment,
            isProtected: true,
          ),
        ),
      ),

      // ==================== MÓDULO RUTINAS ====================

      /// Rutinas Principal
      GoRoute(
        path: AppRoutes.routines,
        name: 'routines',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          context: context,
          state: state,
          child: _buildPlaceholderScreen(
            title: 'Rutinas',
            subtitle: 'Mis rutinas de entrenamiento',
            icon: Icons.fitness_center,
            isProtected: true,
          ),
        ),
      ),

      /// Generar Rutina con IA
      GoRoute(
        path: AppRoutes.generateRoutine,
        name: 'generateRoutine',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: _buildPlaceholderScreen(
            title: 'Generar Rutina',
            subtitle: 'IA de Black Gym',
            icon: Icons.auto_awesome,
            isProtected: true,
          ),
        ),
      ),

      // ==================== MÓDULO PROGRESO ====================

      /// Progreso Principal
      GoRoute(
        path: AppRoutes.progress,
        name: 'progress',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          context: context,
          state: state,
          child: _buildPlaceholderScreen(
            title: 'Progreso',
            subtitle: 'Tu evolución fitness',
            icon: Icons.trending_up,
            isProtected: true,
          ),
        ),
      ),

      // ==================== MÓDULO RECOMENDACIONES ====================

      /// Recomendaciones IA
      GoRoute(
        path: AppRoutes.recommendations,
        name: 'recommendations',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          context: context,
          state: state,
          child: _buildPlaceholderScreen(
            title: 'Recomendaciones',
            subtitle: 'Productos para ti',
            icon: Icons.recommend,
            isProtected: true,
          ),
        ),
      ),

      // ==================== MÓDULO PERFIL ====================

      /// Perfil Principal
      GoRoute(
        path: AppRoutes.profile,
        name: 'profile',
        pageBuilder: (context, state) => _buildPageWithFadeTransition(
          context: context,
          state: state,
          child: _buildPlaceholderScreen(
            title: 'Perfil',
            subtitle: 'Tu información',
            icon: Icons.person,
            isProtected: true,
          ),
        ),
      ),

      /// Editar Perfil
      GoRoute(
        path: AppRoutes.editProfile,
        name: 'editProfile',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: const EditProfileScreen(),
        ),
      ),

      /// Editar Datos Fitness
      GoRoute(
        path: AppRoutes.editFitness,
        name: 'editFitness',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: const EditFitnessScreen(),
        ),
      ),

      /// Cambiar Contraseña
      GoRoute(
        path: AppRoutes.changePassword,
        name: 'changePassword',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: const ChangePasswordScreen(),
        ),
      ),

      /// Configuración
      GoRoute(
        path: AppRoutes.settings,
        name: 'settings',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: const SettingsScreen(),
        ),
      ),

      /// Acerca de
      GoRoute(
        path: AppRoutes.about,
        name: 'about',
        pageBuilder: (context, state) => _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: const AboutScreen(),
        ),
      ),
    ],

    // 🚫 PÁGINA DE ERROR 404
    errorPageBuilder: (context, state) => MaterialPage(
      key: state.pageKey,
      child: Container(
        color: Colors.black,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                color: Color(0xFF27C862),
                size: 80,
              ),
              const SizedBox(height: 24),
              const Text(
                '404',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Página no encontrada',
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
              const SizedBox(height: 32),
              // Botón personalizado sin MaterialLocalizations
              GestureDetector(
                onTap: () => context.go(AppRoutes.home),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF27C862),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Volver al inicio',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  // ==================== TRANSICIONES PERSONALIZADAS ====================

  /// Transición con fade (para pantallas principales)
  static Page<void> _buildPageWithFadeTransition({
    required BuildContext context,
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  /// Transición con slide (para pantallas secundarias)
  static Page<void> _buildPageWithSlideTransition({
    required BuildContext context,
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }

  // ==================== PANTALLAS PLACEHOLDER ====================

  /// Pantalla temporal para desarrollo (hasta crear las pantallas reales en Fase 2)
  static Widget _buildPlaceholderScreen({
    required String title,
    required String subtitle,
    required IconData icon,
    bool isProtected = false,
  }) {
    return Builder(
      builder: (context) {
        return Container(
          color: Colors.black,
          child: SafeArea(
            child: Column(
              children: [
                // Header simple sin AppBar
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      if (context.canPop())
                        GestureDetector(
                          onTap: () => AppRoutes.goBack(context),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ),
                      Expanded(
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (context.canPop())
                        const SizedBox(width: 40), // Espaciador para centrar
                    ],
                  ),
                ),
                const Divider(color: Color(0xFF27C862), height: 1),
                // Body
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: const Color(0xFF27C862).withOpacity(0.1),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF27C862).withOpacity(0.3),
                                blurRadius: 30,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Icon(
                            icon,
                            size: 80,
                            color: const Color(0xFF27C862),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        if (isProtected) ...[
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF27C862).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFF27C862).withOpacity(0.5),
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.lock,
                                  color: Color(0xFF27C862),
                                  size: 16,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Ruta Protegida',
                                  style: TextStyle(
                                    color: Color(0xFF27C862),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 48),
                        Text(
                          '📝 Placeholder - Fase 1.7',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.3),
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          'Esta pantalla será reemplazada en Fase 2',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.3),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 32),
                        // Botón personalizado sin MaterialLocalizations
                        GestureDetector(
                          onTap: () async {
                            // Simular logout para testing
                            await SecureStorage().clearSession();
                            if (context.mounted) {
                              context.go(AppRoutes.login);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.logout,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Cerrar Sesión (Test)',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ), // Cierra Center
                ), // Cierra Expanded
              ],
            ), // Cierra Column
          ), // Cierra SafeArea
        ); // Cierra Container
      },
    );
  }
}
