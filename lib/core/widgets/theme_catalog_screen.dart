import 'package:flutter/material.dart';
import '../../config/theme.dart';

/// 🎨 Catálogo de Componentes del Theme
/// Pantalla de demostración de todos los componentes del sistema de diseño
class ThemeCatalogScreen extends StatelessWidget {
  const ThemeCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: SafeArea(
        child: Column(
          children: [
            // Header simple sin AppBar
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(
                      Icons.arrow_back,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  const Text(
                    'Theme Catalog',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
          _buildSection('Colors', _buildColorsSection()),
          _buildSection('Typography', _buildTypographySection()),
          _buildSection('Buttons', _buildButtonsSection()),
          _buildSection('Inputs', _buildInputsSection()),
          _buildSection('Cards', _buildCardsSection()),
          _buildSection('Stats Cards', _buildStatsCardsSection()),
          _buildSection('Product Card', _buildProductCardSection()),
          _buildSection('Chips', _buildChipsSection()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.h3),
        const SizedBox(height: AppSpacing.md),
        content,
        const SizedBox(height: AppSpacing.xl),
        Divider(color: AppColors.divider, thickness: 1),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  Widget _buildColorsSection() {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        _colorBox('Primary', AppColors.primary),
        _colorBox('Secondary', AppColors.secondary),
        _colorBox('Accent', AppColors.accent),
        _colorBox('Background', AppColors.background),
        _colorBox('Surface', AppColors.surface),
        _colorBox('Card BG', AppColors.cardBackground),
        _colorBox('Border', AppColors.border),
        _colorBox('Success', AppColors.success),
        _colorBox('Error', AppColors.error),
        _colorBox('Warning', AppColors.warning),
      ],
    );
  }

  Widget _colorBox(String label, Color color) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: color,
            borderRadius: AppRadius.smallRadius,
            border: Border.all(color: AppColors.border, width: 1),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }

  Widget _buildTypographySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Heading 1', style: AppTextStyles.h1),
        Text('Heading 2', style: AppTextStyles.h2),
        Text('Heading 3', style: AppTextStyles.h3),
        Text('Heading 4', style: AppTextStyles.h4),
        Text('Heading 5', style: AppTextStyles.h5),
        const SizedBox(height: AppSpacing.sm),
        Text('Body Large - Regular text for descriptions and content',
            style: AppTextStyles.bodyLarge),
        Text('Body Medium - Standard body text for most content',
            style: AppTextStyles.bodyMedium),
        Text('Body Small - Small text for additional information',
            style: AppTextStyles.bodySmall),
        const SizedBox(height: AppSpacing.sm),
        Text('\$45.99', style: AppTextStyles.price),
        Text('\$29.50', style: AppTextStyles.priceSmall),
        Text('LABEL TEXT', style: AppTextStyles.label),
        Text('Caption text', style: AppTextStyles.caption),
        Text('OVERLINE TEXT', style: AppTextStyles.overline),
      ],
    );
  }

  Widget _buildButtonsSection() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            child: const Text('Elevated Button'),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: null,
            child: const Text('Disabled Button'),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {},
            child: const Text('Outlined Button'),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextButton(
              onPressed: () {},
              child: const Text('Text Button'),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('With Icon'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInputsSection() {
    return Column(
      children: [
        TextField(
          decoration: const InputDecoration(
            labelText: 'Username',
            hintText: 'Enter your username',
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        TextField(
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Password',
            hintText: 'Enter your password',
            suffixIcon: Icon(Icons.visibility_off),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        TextField(
          decoration: const InputDecoration(
            labelText: 'Email',
            hintText: 'your@email.com',
            prefixIcon: Icon(Icons.email),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        TextField(
          decoration: const InputDecoration(
            labelText: 'Error Example',
            errorText: 'This field is required',
          ),
        ),
      ],
    );
  }

  Widget _buildCardsSection() {
    return Column(
      children: [
        // Card con borde
        Container(
          width: double.infinity,
          decoration: AppDecorations.cardWithBorder,
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Card with Border', style: AppTextStyles.h5),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'This is a card with green neon border, Black Gym style.',
                style: AppTextStyles.bodyMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        // Card con glow
        Container(
          width: double.infinity,
          decoration: AppDecorations.cardWithGlow,
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Card with Glow Effect', style: AppTextStyles.h5),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'This card has a glowing green neon effect for emphasis.',
                style: AppTextStyles.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCardsSection() {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: AppDecorations.cardWithBorder,
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Text('750', style: AppTextStyles.h2),
                const SizedBox(height: AppSpacing.xs),
                const Icon(
                  Icons.local_fire_department,
                  color: AppColors.secondary,
                  size: 24,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text('Calories Burned', style: AppTextStyles.caption),
              ],
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Container(
            decoration: AppDecorations.cardWithBorder,
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Text('5.2', style: AppTextStyles.h2),
                const SizedBox(height: AppSpacing.xs),
                const Icon(
                  Icons.location_on,
                  color: AppColors.secondary,
                  size: 24,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text('Distance (km)', style: AppTextStyles.caption),
              ],
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Container(
            decoration: AppDecorations.cardWithBorder,
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Text('45', style: AppTextStyles.h2),
                const SizedBox(height: AppSpacing.xs),
                const Icon(
                  Icons.timer,
                  color: AppColors.secondary,
                  size: 24,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text('Active Min', style: AppTextStyles.caption),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProductCardSection() {
    return Container(
      width: 150,
      decoration: BoxDecoration(
        borderRadius: AppRadius.mediumRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Imagen con fondo blanco
          Container(
            width: 150,
            height: 150,
            decoration: AppDecorations.productCard,
            child: const Center(
              child: Icon(
                Icons.shopping_bag,
                size: 60,
                color: Colors.grey,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text('Whey Protein', style: AppTextStyles.bodyMedium),
          Text(
            '45 min • 3 times/week',
            style: AppTextStyles.caption,
          ),
          Text('\$45.99', style: AppTextStyles.priceSmall),
        ],
      ),
    );
  }

  Widget _buildChipsSection() {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        Chip(
          label: const Text('All'),
          backgroundColor: AppColors.secondary,
          labelStyle: AppTextStyles.bodySmall.copyWith(
            color: AppColors.background,
          ),
        ),
        Chip(
          label: const Text('Clothing'),
          backgroundColor: AppColors.surface,
        ),
        Chip(
          label: const Text('Supplements'),
          backgroundColor: AppColors.surface,
        ),
        Chip(
          label: const Text('Equipment'),
          backgroundColor: AppColors.surface,
        ),
      ],
    );
  }
}
