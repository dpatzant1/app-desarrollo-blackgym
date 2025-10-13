# 🔧 Core - Funcionalidades Fundamentales

Esta carpeta contiene las funcionalidades core reutilizables en toda la aplicación.

## 📁 Estructura

### `errors/`
Manejo centralizado de errores.
- **exceptions.dart**: Excepciones personalizadas
- **failures.dart**: Clases de failures
- **error_handler.dart**: Handler central de errores

### `network/`
Capa de red y conectividad.
- **api_client.dart**: Cliente HTTP (Dio) con interceptors
- **api_endpoints.dart**: Definición de endpoints del backend
- **api_interceptor.dart**: Interceptor para logs y tokens JWT
- **network_info.dart**: Verificación de conectividad

### `utils/`
Utilidades reutilizables.
- **validators.dart**: Validadores de formularios
- **formatters.dart**: Formateadores (moneda, fecha)
- **logger.dart**: Wrapper de logging
- **dialogs.dart**: Helpers para diálogos
- **snackbar.dart**: Helpers para snackbars

### `widgets/`
Widgets base reutilizables con estilo Black Gym.
- **app_button.dart**: Botón personalizado
- **app_text_field.dart**: Input personalizado
- **app_card.dart**: Card con estilo neón
- **loading_indicator.dart**: Indicador de carga
- **error_view.dart**: Vista de error
- **empty_state.dart**: Estado vacío
- **app_app_bar.dart**: AppBar personalizada

## 🎯 Principio

Todo lo que esté en `core/` debe ser:
- ✅ Reutilizable en múltiples features
- ✅ Sin dependencias de features específicos
- ✅ Independiente de la lógica de negocio
- ✅ Testeable unitariamente

## 🔌 Ejemplo de Uso

```dart
// Usar cliente API
final apiClient = ApiClient();
final response = await apiClient.get('/productos');

// Usar validadores
final emailError = Validators.email('test@example.com');

// Usar widgets
AppButton(
  text: 'Iniciar Sesión',
  onPressed: () {},
  isLoading: false,
)
```

---

**Última actualización:** 11 de octubre de 2025
