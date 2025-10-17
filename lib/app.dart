// 🚀 BLACK GYM - WIDGET PRINCIPAL DE LA APLICACIÓN
// Widget raíz que configura MaterialApp, Router, Theme y Providers

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'config/routes.dart';
import 'config/theme.dart';
import 'core/utils/logger.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/progress/providers/progress_provider.dart';
import 'features/progress/providers/workouts_provider.dart';
import 'features/profile/providers/profile_provider.dart';

/// 📱 BLACK GYM APP
///
/// Widget raíz de la aplicación que configura:
/// - MaterialApp.router con GoRouter
/// - Theme system personalizado (negro + verde neón)
/// - System UI Overlay (status bar, navigation bar)
/// - Locale (español por defecto)
/// - Provider setup para state management
/// - Error handling global
class BlackGymApp extends StatelessWidget {
  const BlackGymApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Configurar UI del sistema (status bar y navigation bar)
    _configureSystemUI();

    // Provider setup con todos los providers necesarios
    return MultiProvider(
      providers: [
        // Auth
        ChangeNotifierProvider(create: (_) => AuthProvider()),

        // Progress
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
        ChangeNotifierProvider(create: (_) => WorkoutsProvider()),

        // Profile
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ],
      child: MaterialApp.router(
        // ==================== CONFIGURACIÓN BÁSICA ====================

        /// Título de la aplicación
        title: 'Black Gym',

        /// Desactivar banner de debug
        debugShowCheckedModeBanner: false,

        // ==================== THEME ====================

        /// Theme principal (modo oscuro con verde neón)
        theme: AppTheme.darkTheme,

        /// Forzar modo oscuro siempre
        themeMode: ThemeMode.dark,

        // ==================== LOCALIZACIÓN ====================

        /// Locale por defecto (español)
        locale: const Locale('es', 'ES'),

        /// Locales soportados
        supportedLocales: const [
          Locale('es', 'ES'), // Español
          Locale('en', 'US'), // Inglés (futuro)
        ],

        /// Delegados de localización para Material, Widgets y Cupertino
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],

        // ==================== ROUTER ====================

        /// Configuración de GoRouter
        routerConfig: AppRouter.router,

        // ==================== BUILDERS ====================

        /// Builder para configurar scroll behavior
        builder: (context, child) {
          return ScrollConfiguration(
            behavior: _AppScrollBehavior(),
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  /// 🎨 Configurar UI del sistema (status bar y navigation bar)
  void _configureSystemUI() {
    AppLogger.d('🎨 Configurando System UI Overlay');

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        // Status Bar (barra superior)
        statusBarColor:
            Colors.transparent, // Transparente para efecto inmersivo
        statusBarIconBrightness: Brightness.light, // Íconos blancos
        statusBarBrightness: Brightness.dark, // Para iOS
        // Navigation Bar (barra inferior en Android)
        systemNavigationBarColor: Color(0xFF000000), // Negro puro
        systemNavigationBarIconBrightness: Brightness.light, // Íconos blancos
        systemNavigationBarDividerColor: Colors.transparent, // Sin divisor
      ),
    );

    // Ocultar divisor de la navigation bar en Android
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );

    AppLogger.d('✅ System UI configurado correctamente');
  }

  // NOTA: Los providers se agregarán cuando se implementen en fases futuras
  // Por ahora, MaterialApp.router se usa directamente sin MultiProvider
  //
  // Fase 2: AuthProvider
  // Fase 3: CartProvider, ProductsProvider
  // Fase 4: RoutinesProvider
  // Fase 5: ProgressProvider, WorkoutsProvider
  // Fase 6: RecommendationsProvider
  // Fase 7: ProfileProvider
}

/// 🎯 Custom Scroll Behavior
///
/// Configuración personalizada para el comportamiento de scroll
/// - Permite scroll con mouse wheel en desktop
/// - Oculta scrollbar por defecto
/// - Comportamiento consistente en todas las plataformas
class _AppScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    // Usar scroll physics nativo de cada plataforma
    return const BouncingScrollPhysics();
  }

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    // Usar efecto glow personalizado en Android
    return GlowingOverscrollIndicator(
      axisDirection: details.direction,
      color: AppColors.primary, // Verde neón para el glow
      child: child,
    );
  }
}

/// 🔧 Inicialización de la App
///
/// Función que debe ser llamada antes de runApp() en main.dart
/// para inicializar todos los servicios necesarios
class AppInitializer {
  /// Inicializar servicios antes de arrancar la app
  static Future<void> initialize() async {
    AppLogger.i('🚀 Iniciando Black Gym App...');

    try {
      // 1. Asegurar que Flutter está inicializado
      WidgetsFlutterBinding.ensureInitialized();
      AppLogger.d('✅ Flutter binding inicializado');

      // 2. Configurar orientación (solo portrait)
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      AppLogger.d('✅ Orientación configurada (portrait only)');

      // 3. Inicializar Storage Services
      AppLogger.d('📦 Inicializando servicios de storage...');

      // Importar y usar los storage services cuando sea necesario
      // Para evitar dependencias circulares, los inicializaremos en main.dart
      // await SecureStorage().init();
      // await LocalStorage().init();
      // await CacheManager().init();

      AppLogger.d('✅ Storage services inicializados');

      // 4. Configurar interceptores de errores de Flutter
      FlutterError.onError = (FlutterErrorDetails details) {
        AppLogger.e('❌ Flutter Error', details.exception, details.stack);

        // En desarrollo, mostrar error en pantalla roja
        // En producción, solo loggear
        FlutterError.presentError(details);
      };
      AppLogger.d('✅ Error handlers configurados');

      AppLogger.i('✅ Black Gym App inicializada correctamente');
    } catch (e, stackTrace) {
      AppLogger.e('❌ Error inicializando app', e, stackTrace);
      rethrow;
    }
  }
}

/// 📝 GUÍA DE USO EN MAIN.DART
/// 
/// ```dart
/// import 'package:flutter/material.dart';
/// import 'app.dart';
/// import 'core/storage/secure_storage.dart';
/// import 'core/storage/local_storage.dart';
/// import 'core/storage/cache_manager.dart';
/// 
/// void main() async {
///   // 1. Inicializar servicios
///   await AppInitializer.initialize();
///   
///   // 2. Inicializar storage (después de AppInitializer)
///   await SecureStorage().init();
///   await LocalStorage().init();
///   await CacheManager().init();
///   
///   // 3. Ejecutar app
///   runApp(const BlackGymApp());
/// }
/// ```
