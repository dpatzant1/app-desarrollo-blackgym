import 'package:flutter/services.dart';

/// 🔐 Validadores de formularios para Black Gym
/// Validadores reutilizables para todos los formularios de la app
class Validators {
  Validators._();

  // ============================================================================
  // 📧 EMAIL
  // ============================================================================

  /// Valida formato de email
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'El email es requerido';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Ingresa un email válido';
    }

    return null;
  }

  // ============================================================================
  // 🔒 PASSWORD
  // ============================================================================

  /// Valida contraseña (mínimo 6 caracteres)
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es requerida';
    }

    if (value.length < 6) {
      return 'La contraseña debe tener al menos 6 caracteres';
    }

    return null;
  }

  /// Valida contraseña fuerte (mínimo 8 caracteres, mayúscula, minúscula, número)
  static String? strongPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es requerida';
    }

    if (value.length < 8) {
      return 'La contraseña debe tener al menos 8 caracteres';
    }

    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Debe contener al menos una mayúscula';
    }

    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Debe contener al menos una minúscula';
    }

    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Debe contener al menos un número';
    }

    return null;
  }

  /// Valida que las contraseñas coincidan
  static String? confirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Confirma tu contraseña';
    }

    if (value != password) {
      return 'Las contraseñas no coinciden';
    }

    return null;
  }

  // ============================================================================
  // 👤 NOMBRE
  // ============================================================================

  /// Valida nombre (mínimo 2 caracteres, solo letras y espacios)
  static String? name(String? value) {
    if (value == null || value.isEmpty) {
      return 'El nombre es requerido';
    }

    if (value.length < 2) {
      return 'El nombre debe tener al menos 2 caracteres';
    }

    final nameRegex = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$');
    if (!nameRegex.hasMatch(value)) {
      return 'El nombre solo puede contener letras';
    }

    return null;
  }

  // ============================================================================
  // 📱 TELÉFONO
  // ============================================================================

  /// Valida número de teléfono (10 dígitos)
  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return 'El teléfono es requerido';
    }

    final phoneRegex = RegExp(r'^\d{10}$');
    if (!phoneRegex.hasMatch(value.replaceAll(RegExp(r'[\s-]'), ''))) {
      return 'Ingresa un teléfono válido (10 dígitos)';
    }

    return null;
  }

  /// Valida teléfono opcional
  static String? phoneOptional(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Opcional
    }

    return phone(value);
  }

  // ============================================================================
  // 🔢 NÚMEROS
  // ============================================================================

  /// Valida que sea un número
  static String? number(String? value) {
    if (value == null || value.isEmpty) {
      return 'Este campo es requerido';
    }

    if (double.tryParse(value) == null) {
      return 'Ingresa un número válido';
    }

    return null;
  }

  /// Valida que sea un número positivo
  static String? positiveNumber(String? value) {
    final numberValidation = number(value);
    if (numberValidation != null) return numberValidation;

    final num = double.parse(value!);
    if (num <= 0) {
      return 'El número debe ser mayor a 0';
    }

    return null;
  }

  /// Valida que sea un número entero
  static String? integer(String? value) {
    if (value == null || value.isEmpty) {
      return 'Este campo es requerido';
    }

    if (int.tryParse(value) == null) {
      return 'Ingresa un número entero válido';
    }

    return null;
  }

  /// Valida rango numérico
  static String? numberInRange(String? value, double min, double max) {
    final numberValidation = number(value);
    if (numberValidation != null) return numberValidation;

    final num = double.parse(value!);
    if (num < min || num > max) {
      return 'Debe estar entre $min y $max';
    }

    return null;
  }

  // ============================================================================
  // 💪 FITNESS
  // ============================================================================

  /// Valida peso (kg) - entre 20 y 300
  static String? weight(String? value) {
    return numberInRange(value, 20, 300);
  }

  /// Valida altura (cm) - entre 100 y 250
  static String? height(String? value) {
    return numberInRange(value, 100, 250);
  }

  /// Valida porcentaje - entre 0 y 100
  static String? percentage(String? value) {
    return numberInRange(value, 0, 100);
  }

  // ============================================================================
  // 📝 TEXTO
  // ============================================================================

  /// Valida campo requerido
  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return fieldName != null 
          ? '$fieldName es requerido' 
          : 'Este campo es requerido';
    }
    return null;
  }

  /// Valida longitud mínima
  static String? minLength(String? value, int min) {
    if (value == null || value.isEmpty) {
      return 'Este campo es requerido';
    }

    if (value.length < min) {
      return 'Debe tener al menos $min caracteres';
    }

    return null;
  }

  /// Valida longitud máxima
  static String? maxLength(String? value, int max) {
    if (value == null || value.isEmpty) {
      return null;
    }

    if (value.length > max) {
      return 'No puede tener más de $max caracteres';
    }

    return null;
  }

  /// Valida rango de longitud
  static String? lengthRange(String? value, int min, int max) {
    if (value == null || value.isEmpty) {
      return 'Este campo es requerido';
    }

    if (value.length < min || value.length > max) {
      return 'Debe tener entre $min y $max caracteres';
    }

    return null;
  }

  // ============================================================================
  // 🏷️ VALIDADORES COMPUESTOS
  // ============================================================================

  /// Combina múltiples validadores
  static String? Function(String?) combine(
    List<String? Function(String?)> validators,
  ) {
    return (String? value) {
      for (final validator in validators) {
        final result = validator(value);
        if (result != null) return result;
      }
      return null;
    };
  }
}

/// 🔢 Formateadores de input (TextInputFormatter)
class InputFormatters {
  InputFormatters._();

  /// Solo números
  static List<TextInputFormatter> get numbersOnly => [
        FilteringTextInputFormatter.digitsOnly,
      ];

  /// Solo letras y espacios
  static List<TextInputFormatter> get lettersOnly => [
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]')),
      ];

  /// Email (sin espacios)
  static List<TextInputFormatter> get email => [
        FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ];

  /// Números decimales (con punto)
  static List<TextInputFormatter> get decimal => [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
      ];

  /// Teléfono (10 dígitos)
  static List<TextInputFormatter> get phone => [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(10),
      ];

  /// Limitar longitud
  static List<TextInputFormatter> maxLength(int max) => [
        LengthLimitingTextInputFormatter(max),
      ];
}
