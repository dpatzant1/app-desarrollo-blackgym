# 🇬🇹 CONFIGURACIÓN DE MONEDA - BLACK GYM

**Fecha:** 11 de octubre de 2025  
**Moneda Oficial:** Quetzal Guatemalteco (GTQ)  
**Símbolo:** Q

---

## 💰 INFORMACIÓN DE LA MONEDA

### **Quetzal Guatemalteco (GTQ)**
- **Código ISO:** GTQ
- **Símbolo:** Q
- **País:** Guatemala 🇬🇹
- **Decimales:** 2 (centavos)
- **Formato:** Q1,234.56

---

## ✅ CONFIGURACIÓN EN FLUTTER

### **Archivo:** `lib/core/utils/formatters.dart`

```dart
/// Formatea número a moneda guatemalteca (GTQ - Quetzales)
/// Ejemplo: 1234.56 → "Q1,234.56"
static String currency(double amount, {String symbol = 'Q'}) {
  final formatter = NumberFormat.currency(
    locale: 'es_GT',  // ✅ Español de Guatemala
    symbol: symbol,    // ✅ Q por defecto
    decimalDigits: 2,  // ✅ 2 decimales
  );
  return formatter.format(amount);
}
```

### **Locale Configurado:**
- `locale: 'es_GT'` - Español de Guatemala
- Separador de miles: coma (,)
- Separador decimal: punto (.)

---

## 📝 EJEMPLOS DE USO

### **1. Precio de Producto**
```dart
// Input: 150.00
Formatters.currency(150.00)
// Output: "Q150.00"

Formatters.price(producto.precio)
// Output: "Q150.00"
```

### **2. Total de Orden**
```dart
// Input: 1234.56
Formatters.currency(1234.56)
// Output: "Q1,234.56"
```

### **3. Sin Símbolo**
```dart
// Input: 999.99
Formatters.currencyNoSymbol(999.99)
// Output: "999.99"
```

### **4. En UI**
```dart
// En widgets
Text(
  'Precio: ${Formatters.currency(producto.precio)}',
  // Muestra: "Precio: Q150.00"
)

// En cards
AppCard(
  child: Column(
    children: [
      Text('Total'),
      Text(
        Formatters.currency(orden.total),
        style: AppTextStyles.h3,
      ),
    ],
  ),
)
```

---

## 🔄 INTEGRACIÓN CON BACKEND

### **Backend (Node.js)**
El backend almacena precios como `NUMERIC(10,2)`:

```sql
-- Tabla productos
precio NUMERIC(10,2)  -- Ejemplo: 150.00

-- Tabla ordenes
total NUMERIC(10,2)   -- Ejemplo: 1234.56
```

### **Response JSON del Backend:**
```json
{
  "producto": {
    "nombre": "Proteína Whey",
    "precio": 150.00,  // ✅ Número sin formato
    "stock": 25
  }
}
```

### **Flutter Formatea para Display:**
```dart
// Backend retorna: 150.00
// Flutter muestra: "Q150.00"

final precio = producto.precio; // 150.00 (double)
final precioFormateado = Formatters.currency(precio); // "Q150.00" (String)
```

---

## ⚠️ IMPORTANTE: NO CONFUNDIR

### ❌ **INCORRECTO - Otras monedas:**
```dart
// NO usar pesos mexicanos (MXN)
locale: 'es_MX'  ❌
symbol: '\$'     ❌

// NO usar dólares (USD)
locale: 'en_US'  ❌
symbol: '\$'     ❌

// NO usar euros (EUR)
locale: 'es_ES'  ❌
symbol: '€'      ❌
```

### ✅ **CORRECTO - Quetzales:**
```dart
// SÍ usar quetzales guatemaltecos (GTQ)
locale: 'es_GT'  ✅
symbol: 'Q'      ✅
```

---

## 🧪 CASOS DE PRUEBA

### **Test 1: Precio Básico**
```dart
test('Debe formatear precio básico', () {
  expect(Formatters.currency(100.00), 'Q100.00');
});
```

### **Test 2: Precio con Miles**
```dart
test('Debe formatear precio con miles', () {
  expect(Formatters.currency(1500.00), 'Q1,500.00');
});
```

### **Test 3: Precio con Centavos**
```dart
test('Debe incluir centavos', () {
  expect(Formatters.currency(99.99), 'Q99.99');
});
```

### **Test 4: Sin Símbolo**
```dart
test('Debe formatear sin símbolo', () {
  expect(Formatters.currencyNoSymbol(250.00), '250.00');
});
```

---

## 📋 CHECKLIST DE VALIDACIÓN

Antes de cada release, verificar:

- [ ] Todos los precios muestran símbolo "Q"
- [ ] Formato de números usa coma para miles (Q1,234.56)
- [ ] Locale es `es_GT` en todos los formatters
- [ ] Backend retorna números sin formato (150.00)
- [ ] Flutter formatea solo para display
- [ ] No se envían strings formateados al backend
- [ ] Tests de moneda pasando

---

## 🌍 CONTEXTO REGIONAL

### **Guatemala - Información Fiscal**
- Moneda: Quetzal (GTQ)
- IVA: 12% (si aplica en futuro)
- Formato de fecha: dd/MM/yyyy
- Idioma: Español

### **Símbolos Comunes:**
- Moneda: Q
- Porcentaje: %
- Temperatura: °C
- Peso: kg
- Distancia: km

---

## 🔧 MANTENIMIENTO

### **Si se necesita cambiar el símbolo:**
```dart
// Por defecto usa 'Q', pero es customizable
Formatters.currency(150.00, symbol: 'GTQ')
// Output: "GTQ150.00"
```

### **Si se necesita cambiar decimales:**
```dart
// Actualmente: 2 decimales (centavos)
// Si se requiere cambio, modificar en formatters.dart
decimalDigits: 2  // ✅ 2 decimales por defecto
```

---

## 📞 REFERENCIAS

- **ISO 4217:** GTQ
- **Banco de Guatemala:** https://www.banguat.gob.gt/
- **Flutter Intl Package:** https://pub.dev/packages/intl
- **Locale es_GT:** Español de Guatemala

---

## 📝 NOTAS FINALES

1. ✅ **Moneda configurada:** Quetzales (Q)
2. ✅ **Locale configurado:** es_GT
3. ✅ **Backend compatible:** Retorna números sin formato
4. ✅ **Flutter formatea:** Solo para display
5. ✅ **Documentación:** Completa

**¡IMPORTANTE:** Toda la aplicación usa Quetzales guatemaltecos (GTQ). No usar otras monedas.

---

**Última actualización:** 11 de octubre de 2025  
**Responsable:** Equipo de Desarrollo Black Gym  
**Estado:** ✅ Configurado y documentado
