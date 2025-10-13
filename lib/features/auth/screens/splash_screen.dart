import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../../config/theme.dart';
import '../../../core/utils/logger.dart';
import '../providers/auth_provider.dart';

/// Pantalla de Splash con animación de texto "Black Gym"
/// 
/// Funcionalidad:
/// - Muestra el nombre "Black Gym" con animación de fade y escala
/// - Verifica si hay sesión guardada usando AuthProvider
/// - Navega a `/home` si está autenticado
/// - Navega a `/login` si no está autenticado
/// - Timeout mínimo de 2 segundos para mostrar animación
/// 
/// Animaciones implementadas:
/// - Fade In: De transparente a opaco
/// - Scale: De pequeño a tamaño normal
/// - Glow effect: Resplandor verde neón en el texto
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    AppLogger.i('SplashScreen inicializado');

    // Configurar animaciones
    _animationController = AnimationController(
      vsync: this,
      duration: AppDurations.slow, // 800ms
    );

    // Animación de fade: 0.0 → 1.0
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeIn,
      ),
    );

    // Animación de escala: 0.5 → 1.0
    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    // Iniciar animación y verificar autenticación
    _initializeApp();
  }

  /// Inicializa la app: ejecuta animación y verifica sesión
  Future<void> _initializeApp() async {
    try {
      AppLogger.d('Iniciando animación de splash');
      
      // Iniciar animación
      _animationController.forward();

      // Verificar autenticación en paralelo con animación
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      
      AppLogger.d('Verificando sesión guardada...');
      await authProvider.checkAuth();

      // Esperar mínimo 2 segundos para que se vea la animación
      await Future.delayed(const Duration(seconds: 2));

      // Verificar si el widget sigue montado antes de navegar
      if (!mounted) {
        AppLogger.w('Widget desmontado antes de navegar');
        return;
      }

      // Navegar según el estado de autenticación
      _navigateToNextScreen(authProvider);
    } catch (e) {
      AppLogger.e('Error en splash screen: $e');
      
      // En caso de error, navegar a login por seguridad
      if (mounted) {
        AppLogger.d('Navegando a /login por error');
        context.go('/login');
      }
    }
  }

  /// Navega a la pantalla correspondiente según autenticación
  void _navigateToNextScreen(AuthProvider authProvider) {
    if (authProvider.isAuthenticated) {
      AppLogger.i('Usuario autenticado, navegando a /home');
      AppLogger.d('Usuario: ${authProvider.currentUser?.nombre}');
      context.go('/home');
    } else {
      AppLogger.i('Usuario no autenticado, navegando a /login');
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    AppLogger.d('SplashScreen disposed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // Negro profundo
      body: Center(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Texto "Black Gym" con efecto glow
                    Text(
                      'Black Gym',
                      style: AppTextStyles.h1.copyWith(
                        fontSize: 48,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2.0,
                        shadows: [
                          // Efecto glow verde neón
                          Shadow(
                            color: AppColors.primary.withOpacity(0.8),
                            blurRadius: 20,
                          ),
                          Shadow(
                            color: AppColors.primary.withOpacity(0.6),
                            blurRadius: 40,
                          ),
                          Shadow(
                            color: AppColors.primary.withOpacity(0.4),
                            blurRadius: 60,
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Indicador de carga minimalista
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
