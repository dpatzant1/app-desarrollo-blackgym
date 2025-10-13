import 'package:intl/intl.dart';

/// 💰 Formateadores para Black Gym
/// Utilidades para formatear moneda, fechas, números, etc.
class Formatters {
  Formatters._();

  // ============================================================================
  // 💵 MONEDA
  // ============================================================================

  /// Formatea número a moneda guatemalteca (GTQ - Quetzales)
  /// Ejemplo: 1234.56 → "Q1,234.56"
  static String currency(double amount, {String symbol = 'Q'}) {
    final formatter = NumberFormat.currency(
      locale: 'es_GT',
      symbol: symbol,
      decimalDigits: 2,
    );
    return formatter.format(amount);
  }

  /// Formatea número a moneda sin símbolo
  /// Ejemplo: 1234.56 → "1,234.56"
  static String currencyNoSymbol(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'es_GT',
      symbol: '',
      decimalDigits: 2,
    );
    return formatter.format(amount).trim();
  }

  /// Formatea precio de producto
  /// Ejemplo: 45.99 → "Q45.99"
  static String price(double price) {
    return currency(price);
  }

  // ============================================================================
  // 📅 FECHAS
  // ============================================================================

  /// Formatea fecha a formato corto
  /// Ejemplo: 2025-10-11 → "11/10/2025"
  static String dateShort(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  /// Formatea fecha a formato mediano
  /// Ejemplo: 2025-10-11 → "11 Oct 2025"
  static String dateMedium(DateTime date) {
    return DateFormat('dd MMM yyyy', 'es').format(date);
  }

  /// Formatea fecha a formato largo
  /// Ejemplo: 2025-10-11 → "11 de octubre de 2025"
  static String dateLong(DateTime date) {
    return DateFormat('dd \'de\' MMMM \'de\' yyyy', 'es').format(date);
  }

  /// Formatea fecha y hora
  /// Ejemplo: 2025-10-11 14:30 → "11/10/2025 2:30 PM"
  static String dateTime(DateTime date) {
    return DateFormat('dd/MM/yyyy hh:mm a', 'es').format(date);
  }

  /// Formatea solo hora
  /// Ejemplo: 14:30 → "2:30 PM"
  static String time(DateTime date) {
    return DateFormat('hh:mm a', 'es').format(date);
  }

  /// Formatea fecha relativa
  /// Ejemplos: "Hoy", "Ayer", "Hace 3 días", "11/10/2025"
  static String dateRelative(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = DateTime(date.year, date.month, date.day);
    final difference = today.difference(dateOnly).inDays;

    if (difference == 0) {
      return 'Hoy';
    } else if (difference == 1) {
      return 'Ayer';
    } else if (difference < 7) {
      return 'Hace $difference días';
    } else if (difference < 30) {
      final weeks = (difference / 7).floor();
      return 'Hace ${weeks == 1 ? '1 semana' : '$weeks semanas'}';
    } else if (difference < 365) {
      final months = (difference / 30).floor();
      return 'Hace ${months == 1 ? '1 mes' : '$months meses'}';
    } else {
      return dateShort(date);
    }
  }

  /// Formatea nombre de mes
  /// Ejemplo: 10 → "Octubre"
  static String monthName(int month) {
    final months = [
      'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
      'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
    ];
    return months[month - 1];
  }

  /// Formatea nombre de día de la semana
  /// Ejemplo: 1 → "Lunes"
  static String dayName(int day) {
    final days = [
      'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'
    ];
    return days[day - 1];
  }

  // ============================================================================
  // 🔢 NÚMEROS
  // ============================================================================

  /// Formatea número con separadores de miles
  /// Ejemplo: 1234567 → "1,234,567"
  static String number(double number, {int decimals = 0}) {
    final formatter = NumberFormat('#,##0', 'es_GT');
    if (decimals > 0) {
      final pattern = '#,##0.${'0' * decimals}';
      return NumberFormat(pattern, 'es_GT').format(number);
    }
    return formatter.format(number);
  }

  /// Formatea porcentaje
  /// Ejemplo: 0.75 → "75%"
  static String percentage(double value, {int decimals = 0}) {
    final percent = value * 100;
    return '${number(percent, decimals: decimals)}%';
  }

  /// Formatea número decimal
  /// Ejemplo: 12.3456 → "12.35"
  static String decimal(double value, {int decimals = 2}) {
    return value.toStringAsFixed(decimals);
  }

  /// Formatea número compacto
  /// Ejemplos: 1234 → "1.2K", 1234567 → "1.2M"
  static String compact(double number) {
    if (number < 1000) {
      return number.toStringAsFixed(0);
    } else if (number < 1000000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else if (number < 1000000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else {
      return '${(number / 1000000000).toStringAsFixed(1)}B';
    }
  }

  // ============================================================================
  // 💪 FITNESS
  // ============================================================================

  /// Formatea peso
  /// Ejemplo: 75.5 → "75.5 kg"
  static String weight(double kg) {
    return '${decimal(kg, decimals: 1)} kg';
  }

  /// Formatea altura
  /// Ejemplo: 175 → "1.75 m"
  static String height(double cm) {
    final meters = cm / 100;
    return '${decimal(meters, decimals: 2)} m';
  }

  /// Formatea altura en cm
  /// Ejemplo: 175 → "175 cm"
  static String heightCm(double cm) {
    return '${cm.toInt()} cm';
  }

  /// Formatea calorías
  /// Ejemplo: 2500 → "2,500 kcal"
  static String calories(double cal) {
    return '${number(cal, decimals: 0)} kcal';
  }

  /// Formatea distancia
  /// Ejemplo: 5.2 → "5.2 km"
  static String distance(double km) {
    return '${decimal(km, decimals: 1)} km';
  }

  /// Formatea duración en minutos
  /// Ejemplo: 45 → "45 min"
  static String duration(int minutes) {
    if (minutes < 60) {
      return '$minutes min';
    } else {
      final hours = minutes ~/ 60;
      final mins = minutes % 60;
      if (mins == 0) {
        return '$hours h';
      }
      return '$hours h $mins min';
    }
  }

  /// Formatea IMC (Índice de Masa Corporal)
  /// Ejemplo: 24.5 → "24.5"
  static String bmi(double bmi) {
    return decimal(bmi, decimals: 1);
  }

  /// Calcula y formatea IMC desde peso y altura
  /// Ejemplo: (75 kg, 175 cm) → "24.5"
  static String calculateBmi(double weightKg, double heightCm) {
    final heightM = heightCm / 100;
    final bmi = weightKg / (heightM * heightM);
    return Formatters.bmi(bmi);
  }

  // ============================================================================
  // 📝 TEXTO
  // ============================================================================

  /// Capitaliza primera letra
  /// Ejemplo: "hola mundo" → "Hola mundo"
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  /// Capitaliza cada palabra
  /// Ejemplo: "hola mundo" → "Hola Mundo"
  static String capitalizeWords(String text) {
    return text.split(' ').map((word) => capitalize(word)).join(' ');
  }

  /// Limita texto a cierta longitud
  /// Ejemplo: ("Hola mundo", 5) → "Hola..."
  static String truncate(String text, int maxLength, {String suffix = '...'}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}$suffix';
  }

  /// Formatea nombre de usuario (primera letra mayúscula de cada palabra)
  /// Ejemplo: "juan pérez" → "Juan Pérez"
  static String userName(String name) {
    return capitalizeWords(name.toLowerCase());
  }

  // ============================================================================
  // 📦 OTROS
  // ============================================================================

  /// Formatea cantidad con unidad
  /// Ejemplo: (5, "producto", "productos") → "5 productos"
  static String quantity(int count, String singular, String plural) {
    return '$count ${count == 1 ? singular : plural}';
  }

  /// Formatea número de teléfono
  /// Ejemplo: "5512345678" → "55 1234 5678"
  static String phone(String phone) {
    if (phone.length != 10) return phone;
    return '${phone.substring(0, 2)} ${phone.substring(2, 6)} ${phone.substring(6)}';
  }

  /// Formatea tamaño de archivo
  /// Ejemplo: 1536 → "1.5 KB"
  static String fileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1048576) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else if (bytes < 1073741824) {
      return '${(bytes / 1048576).toStringAsFixed(1)} MB';
    } else {
      return '${(bytes / 1073741824).toStringAsFixed(1)} GB';
    }
  }
}
