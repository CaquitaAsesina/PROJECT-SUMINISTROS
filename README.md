# Suministros App

Aplicación Flutter para la gestión de suministros de almacén. Permite trabajar con ubicaciones, registros diarios, exportación PDF y una interfaz moderna con fondo en video y una línea visual blanco/rojo.

## Resumen

La app está pensada para organizar el flujo de trabajo de un almacén en dos módulos principales:

1. Ubicaciones.
2. Registros diarios.

Toda la información se guarda localmente en SQLite mediante Drift, por lo que la aplicación funciona sin conexión una vez instalada.

## Características principales

- Catálogo de productos persistente.
- Gestión de ubicaciones por pasillo, bahía, nivel y posición.
- Registros diarios con nombre, área, origen y cantidad de productos.
- Selección múltiple de productos por registro diario.
- Edición y eliminación de registros.
- Filtros por área y fecha.
- Exportación de registros seleccionados a PDF.
- Apertura opcional del PDF después de la descarga.
- Pantalla principal con video de fondo.
- Interfaz con estilo blanco y rojo.

## Tecnologías usadas

- Flutter
- Dart
- Provider para estado global
- GoRouter para navegación
- Drift para persistencia local
- SQLite para almacenamiento
- pdf para exportación de reportes
- path_provider y path para manejo de archivos
- video_player para el fondo animado de la portada

## Estructura general

- `lib/main.dart`: punto de entrada de la app e inyección de dependencias.
- `lib/routes/app_router.dart`: rutas de navegación.
- `lib/core/database/`: esquema y migraciones de base de datos.
- `lib/core/theme/`: colores y tema global.
- `lib/controllers/`: controladores de estado.
- `lib/services/`: reglas de negocio.
- `lib/repositories/`: acceso a datos con Drift.
- `lib/views/`: pantallas principales de la app.
- `lib/widgets/`: componentes reutilizables.
- `lib/assets/video_fondo.mp4`: video de fondo usado en la pantalla principal.

## Módulos funcionales

### 1. Ubicaciones

Este módulo muestra la jerarquía completa del almacén:

- Pasillo.
- Bahía.
- Nivel.
- Posición.

Desde aquí se puede:

- Ver la estructura de ubicaciones.
- Entrar al detalle de una ubicación.
- Revisar historial de productos por ubicación.
- Crear, editar y eliminar registros de stock por ubicación.

### 2. Registros diarios

Este módulo centraliza los movimientos diarios. Cada registro incluye:

- Nombre.
- Área.
- Ubicación de origen.
- Cantidad de productos.
- Lista de productos seleccionados.
- Fecha y hora de creación.

Además permite:

- Crear registros nuevos.
- Editar registros existentes.
- Eliminar registros.
- Seleccionar varios registros para exportarlos.
- Exportar a PDF.

## Flujo de uso

### Pantalla principal

Al abrir la aplicación se muestra una portada con video de fondo y dos accesos:

- Ubicaciones.
- Registros diarios.

### Crear un registro diario

1. Entra a Registros diarios.
2. Pulsa el botón de nuevo registro.
3. Completa nombre, área, cantidad y origen.
4. Selecciona uno o más productos.
5. Guarda el registro.

### Exportar a PDF

1. Entra a Registros diarios.
2. Activa el modo selección.
3. Marca uno o varios registros.
4. Exporta a PDF.
5. La app guarda el archivo y muestra la opción de abrirlo.

## Requisitos

- Flutter 3.3 o superior.
- Dart 3.3 o superior.
- Windows, macOS, Linux o una plataforma móvil compatible con Flutter.

## Instalación

Clona o abre el proyecto y luego ejecuta:

```bash
flutter pub get
```

Si trabajas en Windows y el proyecto no encuentra Flutter desde la terminal, usa la ruta del SDK instalada en tu equipo.

## Ejecutar la aplicación

```bash
flutter run
```

Si quieres ejecutar en un dispositivo específico, primero lista los disponibles:

```bash
flutter devices
```

Y luego selecciona el objetivo:

```bash
flutter run -d <deviceId>
```

## Generación de código

Drift genera archivos de soporte automáticamente. Si cambias tablas o migraciones, vuelve a regenerar el código:

```bash
flutter pub run build_runner build
```

## Persistencia local

La app guarda los datos en una base SQLite local. Esto incluye:

- Productos.
- Ubicaciones.
- Registros diarios.
- Relación entre registros y productos.

## Exportación PDF

Los PDF se generan localmente y se guardan con un nombre de la forma:

```text
registros_diarios_<timestamp>.pdf
```

La app intenta guardarlos en Descargas cuando la plataforma lo permite. Si no es posible, usa la carpeta de documentos de la aplicación.

## Portada con video

La pantalla principal usa el asset `lib/assets/video_fondo.mp4` como fondo. Si el video no puede inicializarse, la app cae a una portada estática para no romper la navegación.

## Tema visual

La interfaz fue diseñada con una línea visual blanca y roja:

- Blanco para superficies y cuadros.
- Rojo para bordes, acentos y botones principales.
- Tarjetas con estilo moderno y bordes suaves.
- Portada con emblema visual propio.

## Estructura de navegación

- `/` -> pantalla principal.
- `/ubicaciones` -> listado de ubicaciones.
- `/ubicaciones/detalle` -> detalle de ubicación.
- `/ubicaciones/historial` -> historial de producto en una ubicación.
- `/registros` -> listado de registros diarios.
- `/registros/nuevo` -> nuevo registro diario.
- `/registros/detalle` -> detalle de registro diario.
- `/registros/editar` -> edición de registro diario.

## Estado de la app

La app usa `Provider` para el estado y separa responsabilidades en capas:

- Controller.
- Service.
- Repository.
- Database.

## Notas importantes

- El catálogo de productos se sincroniza al iniciar.
- El video de fondo está incluido como asset del proyecto.
- La app está pensada para trabajo local, no para backend remoto.

## Validación

Recomendado antes de entregar cambios:

```bash
flutter analyze
flutter test
```

## Soporte y desarrollo

Si vas a ampliar el proyecto, conviene seguir estas reglas:

- Mantener la lógica de negocio en services.
- Acceder a la base solo desde repositories.
- Dejar las pantallas enfocadas en UI.
- Evitar mezclar persistencia con widgets.

## Licencia

Proyecto interno de gestión de suministros. Ajusta esta sección si deseas publicar el código con una licencia específica.
