# BTG Fondos 

Aplicación desarrollada en Flutter para la gestión de fondos (FPV/FIC) de clientes BTG Pactual.

## Requisitos Cumplidos

### Funcionales
- [x] **Lista de Fondos**: Visualización dinámica de fondos disponibles cargados desde mocks locales.
- [x] **Suscripción con Validación**: Validación de monto mínimo vs saldo disponible ($500.000 iniciales).
- [x] **Notificaciones**: Selección obligatoria de método de notificación (Email/SMS) al suscribirse.
- [x] **Cancelación**: Opción para cancelar suscripción y recuperar el saldo invertido.
- [x] **Historial**: Seguimiento detallado de todas las transacciones (Suscripciones y Cancelaciones).
- [x] **Feedback Visual**: Implementación de Flushbars (SnackBars en la parte superior) para errores y confirmaciones.

### Técnicos
- **Estado**: Gestión robusta con **Riverpod** y Generadores de código.
- **Navegación**: Implementación de **GoRouter** con soporte para Bottom Navigation persistente.
- **Arquitectura**: Clean Architecture simplificada por capas (Data, Domain, Presentation).
- **UI/UX**: Diseño profesional usando colores institucionales, componentes reutilizables (`AppButton`, `AppCard`, `AppText`) y diseño responsivo.
- **Mocks**: Consumo de datos centralizado mediante repositorios y datasources simulados.

## Stack Tecnológico
- **Flutter SDK**
- **Riverpod**: Manejo de estado reactivo.
- **GoRouter**: Enrutamiento declarativo.
- **Flushbar**: Feedback visual premium.
- **Package Info Plus**: Para gestión de versiones.

## Estructura del Proyecto
- `lib/common`: Componentes, temas y utilidades compartidas.
- `lib/config`: Configuración de rutas (`router.dart`), constantes y temas.
- `lib/features/funds`: Lógica central, entidades de Fondos y Transacciones.
- `lib/features/profile`: Vista de perfil del usuario.
- `lib/features/transactions`: Historial de movimientos.

## Ejecución
1. Tener Flutter 3.41.4 instalado.
2. Ejecutar `flutter pub get` para instalar dependencias.
3. Ejecutar el proyecto con `flutter run`.
4. Ejecutar dart run build_runner watch -d para generar los archivos de código.

