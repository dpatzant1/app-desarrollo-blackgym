import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../config/theme.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/utils/snackbar.dart';

/// ℹ️ Pantalla Acerca de Black Gym
///
/// Muestra información sobre la aplicación:
/// - Logo de Black Gym
/// - Versión de la app
/// - Descripción breve
/// - Links a Política de privacidad y Términos de uso
/// - Información de contacto
class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String _appVersion = '...';
  String _buildNumber = '...';

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: 'Acerca de'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Logo de Black Gym
            _buildLogo(),

            const SizedBox(height: 24),

            // Nombre de la app
            _buildAppTitle(),

            const SizedBox(height: 8),

            // Versión
            _buildVersion(),

            const SizedBox(height: 32),

            // Descripción
            _buildDescription(),

            const SizedBox(height: 40),

            // Divider
            const Divider(color: AppColors.border),

            const SizedBox(height: 24),

            // Links
            _buildSectionTitle('Enlaces'),

            const SizedBox(height: 16),

            _buildLinkItem(
              icon: Icons.privacy_tip_outlined,
              title: 'Política de Privacidad',
              onTap: () => _openPrivacyPolicy(context),
            ),

            const SizedBox(height: 12),

            _buildLinkItem(
              icon: Icons.description_outlined,
              title: 'Términos de Uso',
              onTap: () => _openTermsOfService(context),
            ),

            const SizedBox(height: 32),

            // Divider
            const Divider(color: AppColors.border),

            const SizedBox(height: 24),

            // Contacto
            _buildSectionTitle('Contacto'),

            const SizedBox(height: 16),

            _buildContactItem(
              icon: Icons.email_outlined,
              title: 'Email',
              subtitle: 'contacto@blackgym.com',
              onTap: () => _openEmail(context),
            ),

            const SizedBox(height: 12),

            _buildContactItem(
              icon: Icons.phone_outlined,
              title: 'Teléfono',
              subtitle: '+502 1234-5678',
              onTap: () => _openPhone(context),
            ),

            const SizedBox(height: 12),

            _buildContactItem(
              icon: Icons.location_on_outlined,
              title: 'Ubicación',
              subtitle: 'Guatemala, Guatemala',
              onTap: null, // No accionable
            ),

            const SizedBox(height: 32),

            // Divider
            const Divider(color: AppColors.border),

            const SizedBox(height: 24),

            // Redes Sociales (opcional)
            _buildSectionTitle('Síguenos'),

            const SizedBox(height: 16),

            _buildSocialMediaRow(),

            const SizedBox(height: 40),

            // Footer
            _buildFooter(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// Logo con efecto glow
  Widget _buildLogo() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface,
        border: Border.all(color: AppColors.primary, width: 2),
        boxShadow: [
          // Efecto glow verde neón
          BoxShadow(
            color: AppColors.primary.withOpacity(0.5),
            blurRadius: 20,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 40,
            spreadRadius: 4,
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'BG',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }

  /// Título de la app
  Widget _buildAppTitle() {
    return const Text(
      'Black Gym',
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        letterSpacing: 1,
      ),
    );
  }

  /// Versión de la app
  Widget _buildVersion() {
    return Text(
      'Versión $_appVersion (Build $_buildNumber)',
      style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
    );
  }

  /// Descripción de la app
  Widget _buildDescription() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 1),
      ),
      child: const Text(
        'Black Gym es tu compañero definitivo para alcanzar tus objetivos de fitness. '
        'Genera rutinas personalizadas con IA, realiza un seguimiento de tu progreso, '
        'compra suplementos y recibe recomendaciones inteligentes. '
        'Todo en un solo lugar.',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 14,
          color: AppColors.textSecondary,
          height: 1.5,
        ),
      ),
    );
  }

  /// Título de sección
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }

  /// Item de link
  Widget _buildLinkItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: 1),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.textSecondary,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  /// Item de contacto
  Widget _buildContactItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: 1),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: AppColors.primary, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              const Icon(
                Icons.open_in_new,
                color: AppColors.textSecondary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  /// Fila de redes sociales
  Widget _buildSocialMediaRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialMediaButton(
          icon: Icons.facebook,
          label: 'Facebook',
          onTap: () => _openFacebook(context),
        ),
        const SizedBox(width: 16),
        _buildSocialMediaButton(
          icon: Icons.camera_alt, // Instagram icon
          label: 'Instagram',
          onTap: () => _openInstagram(context),
        ),
        const SizedBox(width: 16),
        _buildSocialMediaButton(
          icon: Icons.play_arrow, // YouTube icon
          label: 'YouTube',
          onTap: () => _openYouTube(context),
        ),
      ],
    );
  }

  /// Botón de red social
  Widget _buildSocialMediaButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: 1),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 28),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Footer
  Widget _buildFooter() {
    return Column(
      children: [
        const Text(
          'Desarrollado con 💚 por Black Gym',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 8),
        Text(
          '© ${DateTime.now().year} Black Gym. Todos los derechos reservados.',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, color: AppColors.textTertiary),
        ),
      ],
    );
  }

  // ========== ACCIONES ==========

  /// Abrir política de privacidad
  Future<void> _openPrivacyPolicy(BuildContext context) async {
    const url =
        'https://blackgym.com/privacidad'; // TODO: Reemplazar con URL real
    if (!await _launchUrl(url)) {
      if (context.mounted) {
        AppSnackbar.info(
          context,
          message: 'Próximamente: Política de Privacidad',
        );
      }
    }
  }

  /// Abrir términos de uso
  Future<void> _openTermsOfService(BuildContext context) async {
    const url =
        'https://blackgym.com/terminos'; // TODO: Reemplazar con URL real
    if (!await _launchUrl(url)) {
      if (context.mounted) {
        AppSnackbar.info(context, message: 'Próximamente: Términos de Uso');
      }
    }
  }

  /// Abrir email
  Future<void> _openEmail(BuildContext context) async {
    const url = 'mailto:contacto@blackgym.com';
    if (!await _launchUrl(url)) {
      if (context.mounted) {
        AppSnackbar.error(
          context,
          message: 'No se pudo abrir el cliente de email',
        );
      }
    }
  }

  /// Abrir teléfono
  Future<void> _openPhone(BuildContext context) async {
    const url = 'tel:+50212345678';
    if (!await _launchUrl(url)) {
      if (context.mounted) {
        AppSnackbar.error(context, message: 'No se pudo abrir el marcador');
      }
    }
  }

  /// Abrir Facebook
  Future<void> _openFacebook(BuildContext context) async {
    const url =
        'https://facebook.com/blackgym'; // TODO: Reemplazar con URL real
    if (!await _launchUrl(url)) {
      if (context.mounted) {
        AppSnackbar.info(
          context,
          message: 'Próximamente: Síguenos en Facebook',
        );
      }
    }
  }

  /// Abrir Instagram
  Future<void> _openInstagram(BuildContext context) async {
    const url =
        'https://instagram.com/blackgym'; // TODO: Reemplazar con URL real
    if (!await _launchUrl(url)) {
      if (context.mounted) {
        AppSnackbar.info(
          context,
          message: 'Próximamente: Síguenos en Instagram',
        );
      }
    }
  }

  /// Abrir YouTube
  Future<void> _openYouTube(BuildContext context) async {
    const url = 'https://youtube.com/blackgym'; // TODO: Reemplazar con URL real
    if (!await _launchUrl(url)) {
      if (context.mounted) {
        AppSnackbar.info(context, message: 'Próximamente: Síguenos en YouTube');
      }
    }
  }

  /// Helper para abrir URLs
  Future<bool> _launchUrl(String urlString) async {
    try {
      final uri = Uri.parse(urlString);
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      return false;
    }
  }
}
