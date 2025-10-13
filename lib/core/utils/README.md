# 🛠️ Core Utils - Black Gym

Utilidades reutilizables para toda la aplicación Flutter de Black Gym.

---

## 📦 Archivos de Utilidades

### 1. `validators.dart` - Validadores de Formularios

Validadores para formularios con mensajes en español.

#### **Validadores disponibles:**

```dart
// 📧 EMAIL
Validators.email(value)

// 🔒 PASSWORD
Validators.password(value)
Validators.strongPassword(value)
Validators.confirmPassword(value, passwordValue)

// 👤 NOMBRE
Validators.name(value)

// 📱 TELÉFONO
Validators.phone(value)
Validators.phoneOptional(value)

// 🔢 NÚMEROS
Validators.number(value)
Validators.positiveNumber(value)
Validators.integer(value)
Validators.numberInRange(value, min, max)

// 💪 FITNESS
Validators.weight(value) // 20-300 kg
Validators.height(value) // 100-250 cm
Validators.percentage(value) // 0-100%

// 📝 TEXTO
Validators.required(value, fieldName: 'Campo')
Validators.minLength(value, min)
Validators.maxLength(value, max)
Validators.lengthRange(value, min, max)

// 🏷️ COMBINAR VALIDADORES
Validators.combine([
  Validators.required,
  (value) => Validators.minLength(value, 8),
])
```

#### **Formateadores de Input:**

```dart
// 🔢 Solo números
InputFormatters.numbersOnly

// 🔤 Solo letras
InputFormatters.lettersOnly

// 📧 Email (sin espacios)
InputFormatters.email

// 💰 Decimales
InputFormatters.decimal

// 📱 Teléfono (10 dígitos)
InputFormatters.phone

// 📏 Limitar longitud
InputFormatters.maxLength(50)
```

#### **Ejemplo de uso:**

```dart
AppTextField(
  label: 'Email',
  validator: Validators.email,
  formatters: InputFormatters.email,
)

AppTextField(
  label: 'Peso',
  validator: Validators.weight,
  formatters: InputFormatters.decimal,
  keyboardType: TextInputType.number,
)

AppTextField(
  label: 'Contraseña',
  validator: Validators.strongPassword,
  isPassword: true,
)
```

---

### 2. `formatters.dart` - Formateadores de Datos

Formatea datos para mostrar al usuario de forma legible.

#### **Formateadores disponibles:**

```dart
// 💵 MONEDA (Quetzales Guatemaltecos - GTQ)
Formatters.currency(1234.56) // "Q1,234.56"
Formatters.currencyNoSymbol(1234.56) // "1,234.56"
Formatters.price(45.99) // "Q45.99"

// 📅 FECHAS
Formatters.dateShort(date) // "11/10/2025"
Formatters.dateMedium(date) // "11 Oct 2025"
Formatters.dateLong(date) // "11 de octubre de 2025"
Formatters.dateTime(date) // "11/10/2025 2:30 PM"
Formatters.time(date) // "2:30 PM"
Formatters.dateRelative(date) // "Hoy", "Ayer", "Hace 3 días"
Formatters.monthName(10) // "Octubre"
Formatters.dayName(1) // "Lunes"

// 🔢 NÚMEROS
Formatters.number(1234567) // "1,234,567"
Formatters.percentage(0.75) // "75%"
Formatters.decimal(12.3456, decimals: 2) // "12.35"
Formatters.compact(1234567) // "1.2M"

// 💪 FITNESS
Formatters.weight(75.5) // "75.5 kg"
Formatters.height(175) // "1.75 m"
Formatters.heightCm(175) // "175 cm"
Formatters.calories(2500) // "2,500 kcal"
Formatters.distance(5.2) // "5.2 km"
Formatters.duration(45) // "45 min"
Formatters.bmi(24.5) // "24.5"
Formatters.calculateBmi(75, 175) // "24.5"

// 📝 TEXTO
Formatters.capitalize('hola mundo') // "Hola mundo"
Formatters.capitalizeWords('hola mundo') // "Hola Mundo"
Formatters.truncate('Hola mundo', 5) // "Hola..."
Formatters.userName('juan pérez') // "Juan Pérez"

// 📦 OTROS
Formatters.quantity(5, 'producto', 'productos') // "5 productos"
Formatters.phone('5512345678') // "55 1234 5678"
Formatters.fileSize(1536) // "1.5 KB"
```

#### **Ejemplo de uso:**

```dart
// En widgets
Text(Formatters.currency(producto.precio))
Text(Formatters.dateRelative(orden.fecha))
Text(Formatters.weight(usuario.peso))

// En listas
Text('Total: ${Formatters.currency(total)}')
Text('Fecha: ${Formatters.dateMedium(fecha)}')
Text('IMC: ${Formatters.calculateBmi(peso, altura)}')
```

---

### 3. `logger.dart` - Sistema de Logging

Sistema de logging con diferentes niveles y métodos específicos.

#### **Niveles de logging:**

```dart
AppLogger.d('Debug message') // 🐛 Debug
AppLogger.i('Info message') // ℹ️ Info
AppLogger.w('Warning message') // ⚠️ Warning
AppLogger.e('Error message') // ❌ Error
AppLogger.f('Fatal error') // 💀 Fatal
```

#### **Métodos específicos:**

```dart
// 🌐 API
AppLogger.apiRequest('POST', '/api/productos', data: body)
AppLogger.apiResponse('POST', '/api/productos', 200, data: response)
AppLogger.apiError('POST', '/api/productos', error)

// 🧭 Navegación
AppLogger.navigation('/login', '/home')

// 🔐 Autenticación
AppLogger.auth('login', userId: '123')

// 🔄 Provider
AppLogger.providerState('AuthProvider', 'authenticated')

// 💾 Storage
AppLogger.storage('write', 'token', value: 'abc123')
AppLogger.cache('get', 'productos')

// 🎨 UI Events
AppLogger.uiEvent('button_pressed', data: {'button': 'login'})

// ⏱️ Performance
AppLogger.performance('loadProducts', Duration(milliseconds: 150))

// ✅ Validación
AppLogger.validation('email', true)

// 🚀 Features
AppLogger.featureStart('Checkout')
AppLogger.featureEnd('Checkout', success: true)
```

#### **Timer de performance:**

```dart
// Opción 1: Manual
final timer = PerformanceTimer('loadProducts');
// ... código
timer.stop(); // Logea duración automáticamente

// Opción 2: Con extensión
final timer = 'loadProducts'.startTimer();
// ... código
timer.stop();
```

#### **Configuración:**

```dart
// Cambiar nivel de logging
AppLogger.setLevel(Level.warning); // Solo warnings y errores

// Logger de producción
final logger = AppLogger.production;
```

---

### 4. `dialogs.dart` - Diálogos Helper

Muestra diálogos consistentes en toda la app.

#### **Tipos de diálogos:**

```dart
// ✅ CONFIRMACIÓN
final confirmed = await AppDialogs.showConfirmation(
  context,
  title: '¿Eliminar producto?',
  message: 'Esta acción no se puede deshacer',
  confirmText: 'Eliminar',
  cancelText: 'Cancelar',
  isDangerous: true, // Rojo para acciones peligrosas
);

// ℹ️ INFORMACIÓN
await AppDialogs.showInfo(
  context,
  title: 'Información',
  message: 'Tu rutina ha sido actualizada',
);

// ✅ ÉXITO
await AppDialogs.showSuccess(
  context,
  title: '¡Éxito!',
  message: 'Producto agregado al carrito',
);

// ❌ ERROR
await AppDialogs.showError(
  context,
  title: 'Error',
  message: 'No se pudo conectar al servidor',
  onRetry: () {
    // Reintentar acción
  },
);

// ⚠️ ADVERTENCIA
final confirmed = await AppDialogs.showWarning(
  context,
  title: 'Advertencia',
  message: 'Stock bajo para este producto',
);

// 📝 INPUT
final texto = await AppDialogs.showInput(
  context,
  title: 'Ingresa tu nombre',
  hint: 'Nombre completo',
  validator: Validators.name,
);

// 🔄 LOADING
AppDialogs.showLoading(context, message: 'Generando rutina...');
// ... operación
AppDialogs.hideLoading(context);

// 📋 OPCIONES
final opcion = await AppDialogs.showOptions<String>(
  context,
  title: 'Selecciona intensidad',
  options: [
    DialogOption(
      label: 'Baja',
      icon: Icons.trending_down,
      value: 'baja',
    ),
    DialogOption(
      label: 'Media',
      icon: Icons.trending_flat,
      value: 'media',
    ),
    DialogOption(
      label: 'Alta',
      icon: Icons.trending_up,
      value: 'alta',
    ),
  ],
);

// 🎨 BOTTOM SHEET
await AppDialogs.showBottomSheet(
  context,
  child: MyCustomWidget(),
);
```

---

### 5. `snackbar.dart` - Snackbars Helper

Muestra mensajes temporales al usuario.

#### **Tipos de snackbars:**

```dart
// ✅ ÉXITO
AppSnackbar.success(
  context,
  message: 'Producto guardado',
  title: '¡Éxito!',
);

// ❌ ERROR
AppSnackbar.error(
  context,
  message: 'No se pudo cargar los productos',
  title: 'Error',
  action: SnackBarAction(
    label: 'Reintentar',
    onPressed: () => loadProducts(),
  ),
);

// ⚠️ ADVERTENCIA
AppSnackbar.warning(
  context,
  message: 'Stock bajo',
);

// ℹ️ INFORMACIÓN
AppSnackbar.info(
  context,
  message: 'Nueva versión disponible',
);

// 📝 SIMPLE
AppSnackbar.show(
  context,
  message: 'Datos actualizados',
);

// 🔄 LOADING
AppSnackbar.loading(
  context,
  message: 'Cargando productos...',
);
```

#### **Snackbars específicos de Black Gym:**

```dart
// 🛒 Carrito
AppSnackbar.addedToCart(context, productName: 'Proteína Whey');

// 💪 Rutina
AppSnackbar.routineGenerated(context);

// 📦 Orden
AppSnackbar.orderConfirmed(context, orderNumber: '#12345');

// 📊 Progreso
AppSnackbar.progressSaved(context);

// 🚪 Sesión
AppSnackbar.loggedOut(context);

// 🌐 Conexión
AppSnackbar.noConnection(context);

// 💾 Datos
AppSnackbar.saved(context);
AppSnackbar.deleted(context);
```

#### **Utilidades:**

```dart
// Cerrar todos los snackbars
AppSnackbar.clear(context);

// Cerrar el snackbar actual
AppSnackbar.hide(context);
```

---

## 💡 Ejemplos Combinados

### Formulario con Validación

```dart
AppTextField(
  label: 'Email',
  validator: Validators.email,
  formatters: InputFormatters.email,
  onChanged: (value) {
    AppLogger.validation('email', Validators.email(value) == null);
  },
)
```

### Operación con Loading y Resultado

```dart
Future<void> _deleteProduct() async {
  final confirmed = await AppDialogs.showConfirmation(
    context,
    title: '¿Eliminar producto?',
    message: 'Esta acción no se puede deshacer',
    isDangerous: true,
  );

  if (!confirmed) return;

  try {
    AppDialogs.showLoading(context, message: 'Eliminando...');
    
    await productService.delete(productId);
    
    AppDialogs.hideLoading(context);
    AppSnackbar.deleted(context);
    
    AppLogger.i('Product deleted: $productId');
  } catch (e) {
    AppDialogs.hideLoading(context);
    AppSnackbar.error(
      context,
      message: 'No se pudo eliminar el producto',
      action: SnackBarAction(
        label: 'Reintentar',
        onPressed: _deleteProduct,
      ),
    );
    
    AppLogger.e('Error deleting product', e);
  }
}
```

### **Mostrar Datos Formateados**

```dart
Card(
  child: Column(
    children: [
      Text('Precio: ${Formatters.currency(producto.precio)}'), // Q150.00
      Text('Stock: ${Formatters.quantity(producto.stock, "unidad", "unidades")}'),
      Text('Actualizado: ${Formatters.dateRelative(producto.updatedAt)}'),
    ],
  ),
)
```

---

## 🎨 Diseño Consistente

Todos los helpers usan el tema de Black Gym:
- **Colores:** Verde neón (#27C862), negro, grises
- **Tipografía:** Roboto
- **Espaciado:** AppSpacing
- **Bordes:** AppRadius

---

## 📝 Notas

- Todos los validadores retornan `String?` (null si es válido)
- Todos los formatters retornan `String`
- Los diálogos usan `Future` y retornan valores
- Los snackbars son fire-and-forget
- El logger usa emojis para fácil identificación en consola

---

**Última actualización:** 11 de octubre de 2025
