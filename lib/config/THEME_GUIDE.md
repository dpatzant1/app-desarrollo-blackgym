# 🎨 Guía de Uso del Theme - Black Gym

## 📋 Tabla de Contenidos
1. [Paleta de Colores](#-paleta-de-colores)
2. [Tipografía](#-tipografía)
3. [Componentes](#-componentes)
4. [Espaciados](#-espaciados)
5. [Ejemplos de Uso](#-ejemplos-de-uso)

---

## 🎨 Paleta de Colores

### Colores Principales
```dart
AppColors.primary       // #27C862 - Verde neón principal (marca Black Gym)
AppColors.secondary     // #3AE876 - Verde neón claro (contraste)
AppColors.accent        // #1FAF4E - Verde neón oscuro (variación)
```

### Fondos
```dart
AppColors.background       // #000000 - Negro profundo (fondo app)
AppColors.surface          // #1A1A1A - Gris muy oscuro
AppColors.cardBackground   // #2A2A2A - Gris oscuro medio (cards)
AppColors.inputBackground  // #1F1F1F - Fondo de inputs
```

### Textos
```dart
AppColors.textPrimary     // #FFFFFF - Texto principal (blanco)
AppColors.textSecondary   // #B0B0B0 - Texto secundario (gris claro)
AppColors.textTertiary    // #6B6B6B - Hints y auxiliares
AppColors.textDisabled    // #4A4A4A - Texto deshabilitado
```

### Bordes
```dart
AppColors.border           // #27C862 - Borde verde neón brillante ⭐
AppColors.borderSecondary  // #3A3A3A - Borde gris oscuro
AppColors.divider          // #2A2A2A - Divisores
```

### Estados
```dart
AppColors.success   // #27C862 - Éxito (verde neón)
AppColors.error     // #FF4444 - Error
AppColors.warning   // #FFAA00 - Advertencia
AppColors.info      // #3AE876 - Información (verde claro)
```

---

## 🔤 Tipografía

### Headings (Títulos)
```dart
AppTextStyles.h1  // 32px, Bold - Títulos principales
AppTextStyles.h2  // 28px, Bold - Títulos secundarios
AppTextStyles.h3  // 24px, SemiBold - Títulos terciarios
AppTextStyles.h4  // 20px, SemiBold - Subtítulos
AppTextStyles.h5  // 18px, Medium - Subtítulos pequeños
```

**Ejemplo:**
```dart
Text('Black Gym', style: AppTextStyles.h1)
Text('Daily Summary', style: AppTextStyles.h3)
```

### Body Text (Texto de Cuerpo)
```dart
AppTextStyles.bodyLarge   // 16px, Regular
AppTextStyles.bodyMedium  // 14px, Regular
AppTextStyles.bodySmall   // 12px, Regular
```

**Ejemplo:**
```dart
Text('Descripción del producto', style: AppTextStyles.bodyMedium)
```

### Botones
```dart
AppTextStyles.buttonLarge   // 16px, SemiBold
AppTextStyles.buttonMedium  // 14px, SemiBold
AppTextStyles.buttonSmall   // 12px, Medium
```

### Labels y Captions
```dart
AppTextStyles.label     // 14px, Medium - Etiquetas
AppTextStyles.caption   // 12px, Regular - Texto auxiliar
AppTextStyles.overline  // 10px, Medium, Uppercase
```

### Especiales
```dart
AppTextStyles.price       // 20px, Bold, Verde neón - Precios grandes
AppTextStyles.priceSmall  // 16px, Bold, Verde neón - Precios pequeños
```

**Ejemplo:**
```dart
Text('\$45.99', style: AppTextStyles.price)
```

---

## 📏 Espaciados

```dart
AppSpacing.xs   // 4px  - Extra pequeño
AppSpacing.sm   // 8px  - Pequeño
AppSpacing.md   // 16px - Mediano (por defecto)
AppSpacing.lg   // 24px - Grande
AppSpacing.xl   // 32px - Extra grande
AppSpacing.xxl  // 48px - Extra extra grande
```

**Ejemplo:**
```dart
Padding(
  padding: const EdgeInsets.all(AppSpacing.md),
  child: ...
)
```

---

## 🔲 Border Radius

```dart
AppRadius.sm   // 8px
AppRadius.md   // 12px
AppRadius.lg   // 16px
AppRadius.xl   // 24px
AppRadius.full // 999px (completamente redondo)

// BorderRadius predefinidos
AppRadius.smallRadius    // BorderRadius.circular(8)
AppRadius.mediumRadius   // BorderRadius.circular(12)
AppRadius.largeRadius    // BorderRadius.circular(16)
AppRadius.xlRadius       // BorderRadius.circular(24)
AppRadius.fullRadius     // BorderRadius.circular(999)
```

---

## 🎨 Componentes

### 1. Botones

#### Botón Primario (Verde Neón)
```dart
ElevatedButton(
  onPressed: () {},
  child: const Text('Log In'),
)
```

#### Botón Outlined (Borde Verde Neón)
```dart
OutlinedButton(
  onPressed: () {},
  child: const Text('Sign Up'),
)
```

#### Botón de Texto
```dart
TextButton(
  onPressed: () {},
  child: const Text('Forgot password?'),
)
```

### 2. Cards

#### Card Estándar con Borde Verde Neón ⭐
```dart
Container(
  decoration: AppDecorations.cardWithBorder,
  padding: const EdgeInsets.all(AppSpacing.md),
  child: Column(
    children: [
      Text('Full Body Strength', style: AppTextStyles.h5),
      Text('45 min • 3 times/week', style: AppTextStyles.caption),
    ],
  ),
)
```

#### Card con Efecto Glow
```dart
Container(
  decoration: AppDecorations.cardWithGlow,
  padding: const EdgeInsets.all(AppSpacing.md),
  child: ...
)
```

### 3. Inputs

#### Input Estándar
```dart
TextField(
  decoration: const InputDecoration(
    labelText: 'Username or email',
    hintText: 'Enter your username',
  ),
)
```

#### Input de Password
```dart
TextField(
  obscureText: true,
  decoration: const InputDecoration(
    labelText: 'Password',
    hintText: 'Enter your password',
    suffixIcon: Icon(Icons.visibility_off),
  ),
)
```

### 4. Bottom Navigation Bar

```dart
BottomNavigationBar(
  currentIndex: 0,
  items: const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.fitness_center),
      label: 'Exercises',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.show_chart),
      label: 'Progress',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person),
      label: 'Profile',
    ),
  ],
)
```

### 5. Stats Cards (Estilo Mockup)

```dart
Container(
  decoration: AppDecorations.cardWithBorder,
  padding: const EdgeInsets.all(AppSpacing.md),
  child: Column(
    children: [
      Text('750', style: AppTextStyles.h2),
      const SizedBox(height: AppSpacing.xs),
      const Icon(
        Icons.local_fire_department,
        color: AppColors.secondary,
        size: 20,
      ),
      const SizedBox(height: AppSpacing.xs),
      Text('Calories Burned', style: AppTextStyles.caption),
    ],
  ),
)
```

### 6. Product Card

```dart
Column(
  children: [
    // Imagen con fondo blanco
    Container(
      decoration: AppDecorations.productCard,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Image.network(producto.imagen),
    ),
    const SizedBox(height: AppSpacing.sm),
    Text(producto.nombre, style: AppTextStyles.bodyMedium),
    Text(producto.descripcion, style: AppTextStyles.caption),
    Text('\$${producto.precio}', style: AppTextStyles.priceSmall),
  ],
)
```

---

## 💡 Ejemplos de Uso

### Pantalla de Login
```dart
Scaffold(
  backgroundColor: AppColors.background,
  body: Padding(
    padding: const EdgeInsets.all(AppSpacing.lg),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Logo
        Icon(
          Icons.fitness_center,
          size: 100,
          color: AppColors.secondary,
        ),
        const SizedBox(height: AppSpacing.md),
        
        // Título
        Text('Blackgym', style: AppTextStyles.h1),
        const SizedBox(height: AppSpacing.xl),
        
        // Input de usuario
        TextField(
          decoration: const InputDecoration(
            labelText: 'Username or email',
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        
        // Input de contraseña
        TextField(
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Password',
            suffixIcon: Icon(Icons.visibility_off),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        
        // Botón de login
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            child: const Text('Log In'),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        
        // Forgot password
        TextButton(
          onPressed: () {},
          child: const Text('Forgot password?'),
        ),
        const SizedBox(height: AppSpacing.lg),
        
        // Sign up
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Don't have an account? ",
              style: AppTextStyles.bodyMedium,
            ),
            TextButton(
              onPressed: () {},
              child: const Text('Sign Up'),
            ),
          ],
        ),
      ],
    ),
  ),
)
```

### Stats Row (Daily Summary)
```dart
Row(
  children: [
    Expanded(
      child: Container(
        decoration: AppDecorations.cardWithBorder,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            Text('750', style: AppTextStyles.h2),
            const Icon(Icons.local_fire_department, 
              color: AppColors.secondary),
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
            const Icon(Icons.location_on, 
              color: AppColors.secondary),
            Text('Distance Covered', style: AppTextStyles.caption),
          ],
        ),
      ),
    ),
  ],
)
```

---

## ⏱️ Animaciones

```dart
AppDurations.veryFast  // 100ms
AppDurations.fast      // 200ms
AppDurations.normal    // 300ms
AppDurations.slow      // 500ms
AppDurations.verySlow  // 800ms
```

**Ejemplo:**
```dart
AnimatedContainer(
  duration: AppDurations.normal,
  ...
)
```

---

## 📐 Sombras

```dart
AppShadows.small      // Sombra pequeña
AppShadows.medium     // Sombra mediana
AppShadows.large      // Sombra grande
AppShadows.greenGlow  // Efecto glow verde neón ⭐
```

**Ejemplo:**
```dart
Container(
  decoration: BoxDecoration(
    color: AppColors.cardBackground,
    borderRadius: AppRadius.mediumRadius,
    boxShadow: AppShadows.greenGlow,
  ),
)
```

---

## 🎯 Mejores Prácticas

### ✅ DO (Hacer)
- Usar `AppColors.*` para todos los colores
- Usar `AppTextStyles.*` para todos los textos
- Usar `AppSpacing.*` para todos los espaciados
- Usar `AppDecorations.*` para cards y containers
- Mantener consistencia con el diseño de los mockups

### ❌ DON'T (No hacer)
- ❌ NO usar colores hardcoded: `Color(0xFF...)`
- ❌ NO usar tamaños de fuente directos: `fontSize: 16`
- ❌ NO usar paddings hardcoded: `padding: 16`
- ❌ NO ignorar los estilos de los mockups

---

## 🔗 Imports Necesarios

```dart
import 'package:blackgym_app/config/theme.dart';
```

---

**Fecha de creación:** 11 de octubre de 2025  
**Versión:** 1.0  
**Basado en:** Mockups de diseño Black Gym
