import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../config/theme.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/utils/snackbar.dart';
import '../../../core/utils/dialogs.dart';
import '../providers/profile_provider.dart';

/// ⚙️ Pantalla de Configuración
///
/// Permite al usuario:
/// - Ver información de la app (versión)
/// - Configurar notificaciones (placeholder)
/// - Seleccionar tema (placeholder - solo dark disponible)
/// - Limpiar caché de la app
/// - Eliminar cuenta (con confirmación múltiple)
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = false;
  String _appVersion = '...';
  String _buildNumber = '...';

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
    _loadSettings();
  }

  /// Cargar información de la app
  Future<void> _loadAppInfo() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      setState(() {
        _appVersion = packageInfo.version;
        _buildNumber = packageInfo.buildNumber;
      });
    } catch (e) {
      setState(() {
        _appVersion = '1.0.0';
        _buildNumber = '1';
      });
    }
  }

  /// Cargar configuraciones guardadas
  void _loadSettings() {
    final provider = context.read<ProfileProvider>();
    setState(() {
      _notificationsEnabled = provider.settings.notificationsEnabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: 'Configuración'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Sección: Notificaciones
          _buildSectionTitle('Notificaciones'),
          const SizedBox(height: 12),
          _buildNotificationTile(),

          const SizedBox(height: 24),

          // Sección: Apariencia
          _buildSectionTitle('Apariencia'),
          const SizedBox(height: 12),
          _buildThemeTile(),

          const SizedBox(height: 24),

          // Sección: Almacenamiento
          _buildSectionTitle('Almacenamiento'),
          const SizedBox(height: 12),
          _buildClearCacheTile(),

          const SizedBox(height: 24),

          // Sección: Información de la App
          _buildSectionTitle('Información'),
          const SizedBox(height: 12),
          _buildAppVersionTile(),

          const SizedBox(height: 32),

          // Sección: Zona Peligrosa
          _buildSectionTitle('Zona Peligrosa', isWarning: true),
          const SizedBox(height: 12),
          _buildDeleteAccountTile(),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  /// Construir título de sección
  Widget _buildSectionTitle(String title, {bool isWarning = false}) {
    return Text(
      title,
      style: AppTextStyles.h4.copyWith(
        color: isWarning ? Colors.red : Colors.white,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  /// Tile de notificaciones
  Widget _buildNotificationTile() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.3)),
      ),
      child: SwitchListTile(
        value: _notificationsEnabled,
        onChanged: _handleNotificationToggle,
        title: Text(
          'Notificaciones Push',
          style: AppTextStyles.bodyMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          'Recibe alertas de nuevos productos y promociones',
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        secondary: Icon(
          Icons.notifications_outlined,
          color: _notificationsEnabled
              ? AppColors.primary
              : AppColors.textSecondary,
        ),
        activeColor: AppColors.primary,
      ),
    );
  }

  /// Tile de tema
  Widget _buildThemeTile() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.3)),
      ),
      child: ListTile(
        leading: Icon(Icons.palette_outlined, color: AppColors.textSecondary),
        title: Text(
          'Tema de la App',
          style: AppTextStyles.bodyMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          'Modo oscuro (próximamente más opciones)',
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.5)),
          ),
          child: Text(
            'Oscuro',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  /// Tile de limpiar caché
  Widget _buildClearCacheTile() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.3)),
      ),
      child: ListTile(
        leading: Icon(
          Icons.cleaning_services_outlined,
          color: AppColors.textSecondary,
        ),
        title: Text(
          'Limpiar Caché',
          style: AppTextStyles.bodyMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          'Libera espacio eliminando datos temporales',
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        trailing: Icon(Icons.chevron_right, color: AppColors.textSecondary),
        onTap: _handleClearCache,
      ),
    );
  }

  /// Tile de versión de la app
  Widget _buildAppVersionTile() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.3)),
      ),
      child: ListTile(
        leading: Icon(Icons.info_outline, color: AppColors.textSecondary),
        title: Text(
          'Versión de la App',
          style: AppTextStyles.bodyMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          'Black Gym v$_appVersion (Build $_buildNumber)',
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  /// Tile de eliminar cuenta
  Widget _buildDeleteAccountTile() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
      ),
      child: ListTile(
        leading: const Icon(Icons.delete_forever_outlined, color: Colors.red),
        title: Text(
          'Eliminar Cuenta',
          style: AppTextStyles.bodyMedium.copyWith(
            color: Colors.red,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          'Esta acción no se puede deshacer',
          style: AppTextStyles.bodySmall.copyWith(
            color: Colors.red.withValues(alpha: 0.8),
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.red),
        onTap: _handleDeleteAccount,
      ),
    );
  }

  /// Manejar toggle de notificaciones
  Future<void> _handleNotificationToggle(bool value) async {
    setState(() {
      _notificationsEnabled = value;
    });

    // TODO: Implementar guardado de configuración
    AppSnackbar.info(
      context,
      message: 'Funcionalidad en desarrollo',
    );
  }

  /// Manejar limpiar caché
  Future<void> _handleClearCache() async {
    final confirmed = await AppDialogs.showConfirmation(
      context,
      title: 'Limpiar Caché',
      message:
          '¿Estás seguro de que quieres limpiar el caché?\n\nEsto eliminará imágenes y datos temporales.',
      confirmText: 'Limpiar',
      cancelText: 'Cancelar',
    );

    if (confirmed != true) return;

    try {
      // TODO: Implementar limpieza de caché
      await Future.delayed(const Duration(milliseconds: 500));

      if (!mounted) return;

      AppSnackbar.success(context, message: 'Funcionalidad en desarrollo');
    } catch (e) {
      if (!mounted) return;

      AppSnackbar.error(context, message: 'Error al limpiar caché');
    }
  }

  /// Manejar eliminación de cuenta
  Future<void> _handleDeleteAccount() async {
    // Primera confirmación
    final confirmed1 = await AppDialogs.showConfirmation(
      context,
      title: '⚠️ Eliminar Cuenta',
      message:
          'Esta acción eliminará permanentemente tu cuenta y todos tus datos.\n\n¿Estás seguro?',
      confirmText: 'Continuar',
      cancelText: 'Cancelar',
      isDangerous: true,
    );

    if (confirmed1 != true) return;

    // Segunda confirmación
    final confirmed2 = await AppDialogs.showConfirmation(
      context,
      title: '⚠️ Última Confirmación',
      message:
          'Se eliminarán:\n• Tu perfil\n• Tus rutinas\n• Tu progreso\n• Tus órdenes\n\nEsta acción NO SE PUEDE DESHACER.',
      confirmText: 'Eliminar Definitivamente',
      cancelText: 'Cancelar',
      isDangerous: true,
    );

    if (confirmed2 != true) return;

    // Solicitar contraseña
    final password = await _showPasswordDialog();
    if (password == null || password.isEmpty) return;

    try {
      final provider = context.read<ProfileProvider>();

      // Eliminar cuenta
      final success = await provider.eliminarCuenta(password: password);

      if (!mounted) return;

      if (success) {
        AppSnackbar.success(context, message: 'Cuenta eliminada correctamente');

        // Esperar un momento
        await Future.delayed(const Duration(milliseconds: 500));

        if (!mounted) return;

        // El ProfileProvider ya cerró la sesión automáticamente
        // Navegar al login está manejado por el AuthProvider
      } else {
        AppSnackbar.error(
          context,
          message: provider.errorMessage ?? 'Error al eliminar cuenta',
        );
      }
    } catch (e) {
      if (!mounted) return;

      AppSnackbar.error(
        context,
        message: 'Error inesperado al eliminar cuenta',
      );
    }
  }

  /// Mostrar dialog para ingresar contraseña
  Future<String?> _showPasswordDialog() async {
    final controller = TextEditingController();
    bool obscureText = true;

    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            backgroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: AppColors.border.withValues(alpha: 0.3)),
            ),
            title: Text(
              'Confirmar Identidad',
              style: AppTextStyles.h3.copyWith(color: Colors.white),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ingresa tu contraseña para confirmar:',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    TextField(
                      controller: controller,
                      obscureText: obscureText,
                      autofocus: true,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Contraseña',
                        hintStyle: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        filled: true,
                        fillColor: AppColors.background,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.border.withValues(alpha: 0.3),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.border.withValues(alpha: 0.3),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.primary,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 4,
                      child: IconButton(
                        icon: Icon(
                          obscureText
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: AppColors.textSecondary,
                        ),
                        onPressed: () {
                          setDialogState(() {
                            obscureText = !obscureText;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'Cancelar',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(controller.text),
                child: Text(
                  'Confirmar',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
