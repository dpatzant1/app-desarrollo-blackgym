import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../config/theme.dart';
import '../../../config/routes.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/utils/dialogs.dart';
import '../../../core/utils/snackbar.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/profile_provider.dart';

/// 👤 Pantalla de Perfil de Usuario
///
/// Muestra la información del perfil del usuario, estadísticas generales
/// y opciones para gestionar la cuenta.
///
/// Incluye:
/// - Header con avatar e información básica
/// - Datos fitness (objetivo, peso, altura, IMC)
/// - Estadísticas generales
/// - Menú de opciones (editar, configuración, cerrar sesión, etc.)
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  Future<void> _cargarDatos() async {
    final profileProvider = context.read<ProfileProvider>();
    await Future.wait([
      profileProvider.cargarPerfil(),
      profileProvider.cargarConfiguraciones(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: 'Mi Perfil'),
      body: Consumer<ProfileProvider>(
        builder: (context, provider, child) {
          // Loading state
          if (provider.isLoading) {
            return const Center(child: AppLoadingIndicator());
          }

          // Error state
          if (provider.hasError) {
            return AppErrorView(
              message: provider.errorMessage ?? 'Error al cargar el perfil',
              onRetry: _cargarDatos,
            );
          }

          // No data state
          if (!provider.hasData) {
            return const AppErrorView(
              message: 'No se encontró información del perfil',
            );
          }

          final user = provider.user!;

          return RefreshIndicator(
            onRefresh: _cargarDatos,
            color: AppColors.primary,
            backgroundColor: AppColors.surface,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Header con avatar
                  _buildHeader(context, provider),

                  const SizedBox(height: 24),

                  // Datos Fitness
                  _buildFitnessSection(context, user, provider),

                  const SizedBox(height: 24),

                  // Estadísticas Generales
                  _buildStatsSection(context),

                  const SizedBox(height: 24),

                  // Menú de opciones
                  _buildMenuSection(context),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// 👨‍💼 Header con avatar
  Widget _buildHeader(BuildContext context, ProfileProvider provider) {
    final user = provider.user!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.2),
            AppColors.background,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          // Avatar circular con iniciales
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 3),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Center(
              child: Text(
                provider.initials,
                style: AppTextStyles.h1.copyWith(
                  color: AppColors.primary,
                  fontSize: 40,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Nombre
          Text(
            user.nombre,
            style: AppTextStyles.h2.copyWith(color: Colors.white),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),

          // Email
          Text(
            user.email,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  /// 💪 Sección de datos fitness
  Widget _buildFitnessSection(
    BuildContext context,
    dynamic user,
    ProfileProvider provider,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título y botón editar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Datos Fitness',
                style: AppTextStyles.h3.copyWith(color: Colors.white),
              ),
              TextButton.icon(
                onPressed: () {
                  context.push(AppRoutes.editFitness);
                },
                icon: const Icon(Icons.edit, size: 18),
                label: const Text('Editar'),
                style: TextButton.styleFrom(foregroundColor: AppColors.primary),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Cards de datos fitness
          if (provider.hasFitnessData) ...[
            Row(
              children: [
                Expanded(
                  child: _buildFitnessCard(
                    icon: Icons.flag,
                    label: 'Objetivo',
                    value: user.objetivo ?? 'No definido',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFitnessCard(
                    icon: Icons.monitor_weight,
                    label: 'Peso',
                    value: user.peso != null
                        ? '${user.peso!.toStringAsFixed(1)} kg'
                        : '--',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildFitnessCard(
                    icon: Icons.height,
                    label: 'Altura',
                    value: user.altura != null
                        ? '${user.altura!.toStringAsFixed(2)} m'
                        : '--',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFitnessCard(
                    icon: Icons.calculate,
                    label: 'IMC',
                    value: provider.imc != null
                        ? provider.imc!.toStringAsFixed(1)
                        : '--',
                    valueColor: _getImcColor(provider.imc),
                  ),
                ),
              ],
            ),
          ] else ...[
            // Sin datos fitness
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.fitness_center,
                    color: AppColors.textSecondary,
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No has agregado tus datos fitness',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      // TODO: Navegar a editar fitness
                      AppSnackbar.info(
                        context,
                        message: 'Próximamente: Agregar Datos Fitness',
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Agregar Datos'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Card de dato fitness
  Widget _buildFitnessCard({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: 8),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.h4.copyWith(color: valueColor ?? Colors.white),
          ),
        ],
      ),
    );
  }

  /// Obtener color según IMC
  Color _getImcColor(double? imc) {
    if (imc == null) return Colors.white;
    if (imc < 18.5) return Colors.blue;
    if (imc < 25) return AppColors.primary; // Normal
    if (imc < 30) return Colors.orange;
    return Colors.red;
  }

  /// 📊 Sección de estadísticas generales
  Widget _buildStatsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Estadísticas Generales',
            style: AppTextStyles.h3.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  icon: Icons.fitness_center,
                  label: 'Rutinas',
                  value: '--', // TODO: Obtener de un provider
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  icon: Icons.event_available,
                  label: 'Entrenamientos',
                  value: '--', // TODO: Obtener de WorkoutsProvider
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  icon: Icons.shopping_bag,
                  label: 'Órdenes',
                  value: '--', // TODO: Obtener de un provider
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  icon: Icons.event_note,
                  label: 'Días Activo',
                  value: '--', // TODO: Calcular desde createdAt
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Card de estadística
  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.cardWithBorder,
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 32),
          const SizedBox(height: 8),
          Text(value, style: AppTextStyles.h2.copyWith(color: Colors.white)),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  /// ⚙️ Menú de opciones
  Widget _buildMenuSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Opciones',
            style: AppTextStyles.h3.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 16),
          _buildMenuTile(
            icon: Icons.edit,
            title: 'Editar Perfil',
            subtitle: 'Cambia tu nombre y email',
            onTap: () {
              context.push(AppRoutes.editProfile);
            },
          ),
          _buildMenuTile(
            icon: Icons.lock,
            title: 'Cambiar Contraseña',
            subtitle: 'Actualiza tu contraseña',
            onTap: () {
              context.push(AppRoutes.changePassword);
            },
          ),
          _buildMenuTile(
            icon: Icons.shopping_bag,
            title: 'Mis Órdenes',
            subtitle: 'Ver historial de compras',
            onTap: () {
              // TODO: Implementar en Fase 3
              AppSnackbar.info(context, message: 'Próximamente: Mis Órdenes');
            },
          ),
          _buildMenuTile(
            icon: Icons.settings,
            title: 'Configuración',
            subtitle: 'Preferencias de la app',
            onTap: () {
              context.push(AppRoutes.settings);
            },
          ),
          _buildMenuTile(
            icon: Icons.info,
            title: 'Acerca de',
            subtitle: 'Información de la app',
            onTap: () {
              context.push(AppRoutes.about);
            },
          ),
          const Divider(color: AppColors.divider, height: 32),
          _buildMenuTile(
            icon: Icons.logout,
            title: 'Cerrar Sesión',
            subtitle: 'Salir de tu cuenta',
            textColor: Colors.red,
            iconColor: Colors.red,
            onTap: () => _handleLogout(context),
          ),
        ],
      ),
    );
  }

  /// Item del menú
  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? textColor,
    Color? iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: (iconColor ?? AppColors.primary).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: iconColor ?? AppColors.primary, size: 24),
        ),
        title: Text(
          title,
          style: AppTextStyles.bodyLarge.copyWith(
            color: textColor ?? Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        trailing: Icon(Icons.chevron_right, color: AppColors.textSecondary),
      ),
    );
  }

  /// Manejar logout
  Future<void> _handleLogout(BuildContext context) async {
    final confirmed = await AppDialogs.showConfirmation(
      context,
      title: '¿Cerrar sesión?',
      message: '¿Estás seguro de que deseas salir de tu cuenta?',
      confirmText: 'Cerrar Sesión',
      cancelText: 'Cancelar',
      isDangerous: true,
    );

    if (confirmed != true || !context.mounted) return;

    try {
      final authProvider = context.read<AuthProvider>();
      await authProvider.logout();

      if (!context.mounted) return;

      AppSnackbar.success(context, message: 'Sesión cerrada correctamente');
    } catch (e) {
      if (!context.mounted) return;
      AppSnackbar.error(context, message: 'Error al cerrar sesión');
    }
  }
}
