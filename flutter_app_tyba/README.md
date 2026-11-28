# flutter_app_tyba

Prueba técnica Flutter: listado de universidades (vista lista/cuadrícula con paginación) y detalle con carga de imagen y número de estudiantes.

## Requisitos

- Flutter `3.47.0` (ver `.fvmrc`)
- Dart `^3.13.0`

Se recomienda usar [FVM](https://fvm.app/) para fijar la versión exacta de Flutter del proyecto:

```bash
fvm install
fvm use
```

## Dependencias principales

- `flutter_riverpod` — manejo de estado
- `go_router` — navegación
- `image_picker` — cámara / galería

## Cómo correr el proyecto

```bash
flutter pub get
flutter run
```

(o `fvm flutter pub get` / `fvm flutter run` si usas FVM)

## Datos

El listado de universidades se carga desde `assets/universities.json` (dataset local, simula una API paginada de 20 en 20).
