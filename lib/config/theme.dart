import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// 🎨 Sistema de Theme Black Gym
/// Basado en los mockups de diseño con estilo moderno y minimalista

// ============================================================================
// 🎨 COLORES - BLACK GYM THEME
// ============================================================================

class AppColors {
  AppColors._(); // Constructor privado para evitar instanciación

  // ─────────────────────────────────────────────────────────────────────────
  // 🟢 COLORES PRINCIPALES - BASADOS EN VERDE NEÓN #27C862
  // ─────────────────────────────────────────────────────────────────────────
  
  /// Color principal - Verde neón brillante (color base de Black Gym)
  static const Color primary = Color(0xFF27C862);
  
  /// Color secundario - Verde neón más claro para contraste
  static const Color secondary = Color(0xFF3AE876);
  
  /// Color de acento - Verde neón oscuro para variación
  static const Color accent = Color(0xFF1FAF4E);

  // ─────────────────────────────────────────────────────────────────────────
  // ⚫ FONDOS
  // ─────────────────────────────────────────────────────────────────────────
  
  /// Fondo principal de la app - Negro profundo
  static const Color background = Color(0xFF000000);
  
  /// Fondo de superficie - Gris muy oscuro
  static const Color surface = Color(0xFF1A1A1A);
  
  /// Fondo de cards - Gris oscuro medio
  static const Color cardBackground = Color(0xFF2A2A2A);
  
  /// Fondo de inputs y campos
  static const Color inputBackground = Color(0xFF1F1F1F);

  // ─────────────────────────────────────────────────────────────────────────
  // 📝 TEXTOS
  // ─────────────────────────────────────────────────────────────────────────
  
  /// Texto principal - Blanco
  static const Color textPrimary = Color(0xFFFFFFFF);
  
  /// Texto secundario - Gris claro
  static const Color textSecondary = Color(0xFFB0B0B0);
  
  /// Texto terciario / hints - Gris medio
  static const Color textTertiary = Color(0xFF6B6B6B);
  
  /// Texto deshabilitado
  static const Color textDisabled = Color(0xFF4A4A4A);

  // ─────────────────────────────────────────────────────────────────────────
  // 🎨 BORDES Y DIVISORES
  // ─────────────────────────────────────────────────────────────────────────
  
  /// Borde principal - Verde neón brillante
  static const Color border = Color(0xFF27C862);
  
  /// Borde secundario - Gris oscuro
  static const Color borderSecondary = Color(0xFF3A3A3A);
  
  /// Divisor
  static const Color divider = Color(0xFF2A2A2A);

  // ─────────────────────────────────────────────────────────────────────────
  // 🚦 ESTADOS
  // ─────────────────────────────────────────────────────────────────────────
  
  /// Success - Verde neón
  static const Color success = Color(0xFF27C862);
  
  /// Error - Rojo
  static const Color error = Color(0xFFFF4444);
  
  /// Warning - Naranja
  static const Color warning = Color(0xFFFFAA00);
  
  /// Info - Verde claro
  static const Color info = Color(0xFF3AE876);

  // ─────────────────────────────────────────────────────────────────────────
  // 💫 OVERLAYS Y SOMBRAS
  // ─────────────────────────────────────────────────────────────────────────
  
  /// Overlay oscuro para modales
  static const Color overlay = Color(0xAA000000);
  
  /// Shimmer base
  static const Color shimmerBase = Color(0xFF1A1A1A);
  
  /// Shimmer highlight
  static const Color shimmerHighlight = Color(0xFF2A2A2A);
  
  /// Glow del verde neón (para efectos de neón)
  static const Color glowGreen = Color(0x4427C862);
}

// ============================================================================
// 📏 ESPACIADOS Y DIMENSIONES
// ============================================================================

class AppSpacing {
  AppSpacing._();

  /// Extra pequeño - 4px
  static const double xs = 4.0;
  
  /// Pequeño - 8px
  static const double sm = 8.0;
  
  /// Mediano - 16px
  static const double md = 16.0;
  
  /// Grande - 24px
  static const double lg = 24.0;
  
  /// Extra grande - 32px
  static const double xl = 32.0;
  
  /// Extra extra grande - 48px
  static const double xxl = 48.0;
}

// ============================================================================
// 🔲 BORDER RADIUS
// ============================================================================

class AppRadius {
  AppRadius._();

  /// Pequeño - 8px
  static const double sm = 8.0;
  
  /// Mediano - 12px
  static const double md = 12.0;
  
  /// Grande - 16px
  static const double lg = 16.0;
  
  /// Extra grande - 24px
  static const double xl = 24.0;
  
  /// Circular completo
  static const double full = 999.0;

  // BorderRadius predefinidos
  static BorderRadius get smallRadius => BorderRadius.circular(sm);
  static BorderRadius get mediumRadius => BorderRadius.circular(md);
  static BorderRadius get largeRadius => BorderRadius.circular(lg);
  static BorderRadius get xlRadius => BorderRadius.circular(xl);
  static BorderRadius get fullRadius => BorderRadius.circular(full);
}

// ============================================================================
// 🔤 ESTILOS DE TEXTO
// ============================================================================

class AppTextStyles {
  AppTextStyles._();

  // Base font family
  static String get _fontFamily => GoogleFonts.roboto().fontFamily!;

  // ─────────────────────────────────────────────────────────────────────────
  // 📰 HEADINGS
  // ─────────────────────────────────────────────────────────────────────────

  /// H1 - Título principal (32px, Bold)
  static TextStyle get h1 => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        height: 1.2,
      );

  /// H2 - Título secundario (28px, Bold)
  static TextStyle get h2 => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        height: 1.2,
      );

  /// H3 - Título terciario (24px, SemiBold)
  static TextStyle get h3 => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.3,
      );

  /// H4 - Subtítulo (20px, SemiBold)
  static TextStyle get h4 => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.3,
      );

  /// H5 - Subtítulo pequeño (18px, Medium)
  static TextStyle get h5 => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
        height: 1.4,
      );

  // ─────────────────────────────────────────────────────────────────────────
  // 📝 BODY TEXT
  // ─────────────────────────────────────────────────────────────────────────

  /// Body Large - Texto grande (16px, Regular)
  static TextStyle get bodyLarge => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
        height: 1.5,
      );

  /// Body Medium - Texto normal (14px, Regular)
  static TextStyle get bodyMedium => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
        height: 1.5,
      );

  /// Body Small - Texto pequeño (12px, Regular)
  static TextStyle get bodySmall => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.4,
      );

  // ─────────────────────────────────────────────────────────────────────────
  // 🔘 BOTONES
  // ─────────────────────────────────────────────────────────────────────────

  /// Button Large - Texto de botón grande (16px, SemiBold)
  static TextStyle get buttonLarge => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.background,
        height: 1.2,
      );

  /// Button Medium - Texto de botón mediano (14px, SemiBold)
  static TextStyle get buttonMedium => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.background,
        height: 1.2,
      );

  /// Button Small - Texto de botón pequeño (12px, Medium)
  static TextStyle get buttonSmall => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.background,
        height: 1.2,
      );

  // ─────────────────────────────────────────────────────────────────────────
  // 🏷️ LABELS Y CAPTIONS
  // ─────────────────────────────────────────────────────────────────────────

  /// Label - Etiqueta (14px, Medium)
  static TextStyle get label => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
        height: 1.2,
      );

  /// Caption - Texto auxiliar (12px, Regular)
  static TextStyle get caption => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.3,
      );

  /// Overline - Texto superior (10px, Medium, Uppercase)
  static TextStyle get overline => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: AppColors.textTertiary,
        letterSpacing: 1.5,
        height: 1.6,
      );

  // ─────────────────────────────────────────────────────────────────────────
  // 💰 ESPECIALES
  // ─────────────────────────────────────────────────────────────────────────

  /// Precio - Estilo para mostrar precios (20px, Bold, Verde neón)
  static TextStyle get price => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
        height: 1.2,
      );

  /// Precio pequeño (16px, Bold, Verde neón)
  static TextStyle get priceSmall => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
        height: 1.2,
      );
}

// ============================================================================
// 🎭 THEME DATA - CONFIGURACIÓN PRINCIPAL
// ============================================================================

class AppTheme {
  AppTheme._();

  /// Theme principal de Black Gym
  static ThemeData get darkTheme {
    return ThemeData(
      // ─────────────────────────────────────────────────────────────────────
      // 🎨 CONFIGURACIÓN GENERAL
      // ─────────────────────────────────────────────────────────────────────
      useMaterial3: false, // Usando Material 2 para más control
      brightness: Brightness.dark,
      
      // ─────────────────────────────────────────────────────────────────────
      // 🎨 COLORES
      // ─────────────────────────────────────────────────────────────────────
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      cardColor: AppColors.cardBackground,
      dividerColor: AppColors.divider,
      
      colorScheme: ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        error: AppColors.error,
        onPrimary: AppColors.background,
        onSecondary: AppColors.background,
        onSurface: AppColors.textPrimary,
        onError: AppColors.textPrimary,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 🔤 TIPOGRAFÍA
      // ─────────────────────────────────────────────────────────────────────
      textTheme: TextTheme(
        displayLarge: AppTextStyles.h1,
        displayMedium: AppTextStyles.h2,
        displaySmall: AppTextStyles.h3,
        headlineMedium: AppTextStyles.h4,
        headlineSmall: AppTextStyles.h5,
        bodyLarge: AppTextStyles.bodyLarge,
        bodyMedium: AppTextStyles.bodyMedium,
        bodySmall: AppTextStyles.bodySmall,
        labelLarge: AppTextStyles.buttonLarge,
        labelMedium: AppTextStyles.label,
        labelSmall: AppTextStyles.caption,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 🔘 BOTONES
      // ─────────────────────────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondary,
          foregroundColor: AppColors.background,
          disabledBackgroundColor: AppColors.textDisabled,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.mediumRadius,
          ),
          textStyle: AppTextStyles.buttonLarge,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.secondary,
          side: const BorderSide(color: AppColors.border, width: 2),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.mediumRadius,
          ),
          textStyle: AppTextStyles.buttonLarge,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.secondary,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          textStyle: AppTextStyles.buttonMedium,
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 📝 INPUTS
      // ─────────────────────────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.inputBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.mediumRadius,
          borderSide: const BorderSide(color: AppColors.borderSecondary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.mediumRadius,
          borderSide: const BorderSide(color: AppColors.borderSecondary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.mediumRadius,
          borderSide: const BorderSide(color: AppColors.border, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.mediumRadius,
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppRadius.mediumRadius,
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        labelStyle: AppTextStyles.label.copyWith(color: AppColors.textSecondary),
        hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary),
        errorStyle: AppTextStyles.caption.copyWith(color: AppColors.error),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 📦 CARDS
      // ─────────────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: AppColors.cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
        margin: const EdgeInsets.all(AppSpacing.sm),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 📱 APP BAR
      // ─────────────────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.h4,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 🔲 BOTTOM NAVIGATION BAR
      // ─────────────────────────────────────────────────────────────────────
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.primary,
        selectedItemColor: AppColors.background,
        unselectedItemColor: AppColors.background.withOpacity(0.6),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: AppTextStyles.caption.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.background,
        ),
        unselectedLabelStyle: AppTextStyles.caption.copyWith(
          color: AppColors.background.withOpacity(0.6),
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 🎚️ CHIPS
      // ─────────────────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.secondary,
        disabledColor: AppColors.textDisabled,
        labelStyle: AppTextStyles.bodySmall,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.fullRadius,
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 📊 PROGRESS INDICATORS
      // ─────────────────────────────────────────────────────────────────────
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.secondary,
        linearTrackColor: AppColors.surface,
        circularTrackColor: AppColors.surface,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 🔘 ICON THEME
      // ─────────────────────────────────────────────────────────────────────
      iconTheme: const IconThemeData(
        color: AppColors.textPrimary,
        size: 24,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 📝 DIALOG
      // ─────────────────────────────────────────────────────────────────────
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.largeRadius,
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
        titleTextStyle: AppTextStyles.h4,
        contentTextStyle: AppTextStyles.bodyMedium,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 🍔 DRAWER
      // ─────────────────────────────────────────────────────────────────────
      drawerTheme: const DrawerThemeData(
        backgroundColor: AppColors.surface,
        elevation: 16,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // 📜 LIST TILE
      // ─────────────────────────────────────────────────────────────────────
      listTileTheme: ListTileThemeData(
        textColor: AppColors.textPrimary,
        iconColor: AppColors.textSecondary,
        tileColor: AppColors.surface,
        selectedTileColor: AppColors.secondary.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumRadius,
        ),
      ),
    );
  }
}

// ============================================================================
// 🎭 DECORACIONES PERSONALIZADAS
// ============================================================================

class AppDecorations {
  AppDecorations._();

  /// Card con borde verde neón brillante
  static BoxDecoration get cardWithBorder => BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.mediumRadius,
        border: Border.all(
          color: AppColors.border,
          width: 2,
        ),
      );

  /// Card con glow effect
  static BoxDecoration get cardWithGlow => BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.mediumRadius,
        border: Border.all(
          color: AppColors.border,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.glowGreen,
            blurRadius: 12,
            spreadRadius: 0,
          ),
        ],
      );

  /// Container de producto (card con imagen)
  static BoxDecoration get productCard => BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.mediumRadius,
      );

  /// Bottom navigation personalizado
  static BoxDecoration get bottomNavBar => BoxDecoration(
        color: AppColors.secondary,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(0),
          topRight: Radius.circular(0),
        ),
      );

  /// Gradiente para gráficas
  static LinearGradient get chartGradient => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.secondary.withOpacity(0.3),
          AppColors.secondary.withOpacity(0.0),
        ],
      );
}

// ============================================================================
// ⏱️ DURACIONES DE ANIMACIÓN
// ============================================================================

class AppDurations {
  AppDurations._();

  /// Muy rápido - 100ms
  static const Duration veryFast = Duration(milliseconds: 100);
  
  /// Rápido - 200ms
  static const Duration fast = Duration(milliseconds: 200);
  
  /// Normal - 300ms
  static const Duration normal = Duration(milliseconds: 300);
  
  /// Lento - 500ms
  static const Duration slow = Duration(milliseconds: 500);
  
  /// Muy lento - 800ms
  static const Duration verySlow = Duration(milliseconds: 800);
}

// ============================================================================
// 📐 SOMBRAS
// ============================================================================

class AppShadows {
  AppShadows._();

  /// Sombra pequeña
  static List<BoxShadow> get small => [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ];

  /// Sombra mediana
  static List<BoxShadow> get medium => [
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ];

  /// Sombra grande
  static List<BoxShadow> get large => [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 16,
          offset: const Offset(0, 8),
        ),
      ];

  /// Glow verde neón (efecto neón)
  static List<BoxShadow> get greenGlow => [
        BoxShadow(
          color: AppColors.glowGreen,
          blurRadius: 12,
          spreadRadius: 0,
        ),
      ];
}
