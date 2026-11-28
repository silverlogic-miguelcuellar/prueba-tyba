import 'package:flutter/material.dart';

abstract final class AppColors {
  // ───────────────────────── Marca ─────────────────────────

  /// Color principal de la marca. Botones rellenos, toggle activo, spinners, enlaces.
  static const primary = Color(0xFF0B6E66);

  /// Texto e iconos sobre primary.
  static const onPrimary = Color(0xFFFFFFFF);

  /// Tinte suave de la marca. Fondo del placeholder, chips, círculos de iconos del bottom sheet.
  static const primaryContainer = Color(0xFFDDF0ED);

  /// Texto e iconos sobre primaryContainer (texto de chips, botón tonal).
  static const onPrimaryContainer = Color(0xFF0B5A53);

  // ─────────────────── Superficies y texto ───────────────────

  /// Fondo del Scaffold de todas las pantallas.
  static const background = Color(0xFFF5F6F4);

  /// Tarjetas, items de la lista, bottom sheet y relleno del campo de texto.
  static const surface = Color(0xFFFFFFFF);

  /// Texto principal: títulos, nombres de universidades, valores de campos.
  static const onSurface = Color(0xFF171A1C);

  /// Texto secundario: subtítulos, dominios, etiquetas, texto de ayuda, "Cargando más…".
  static const onSurfaceVariant = Color(0xFF5B6469);

  /// Color de iconos inactivos (por ejemplo, la opción no seleccionada del toggle lista/grid).
  static const iconInactive = Color(0xFF3F484C);

  // ───────────────────── Bordes y neutros ─────────────────────

  /// Borde fino de tarjetas e items de la lista.
  static const outline = Color(0xFFDDE1DE);

  /// Borde del campo de texto en estado normal (sin error).
  static const outlineStrong = Color(0xFF79828A);

  /// Fondo del track del toggle y divisores de las filas de la tarjeta de información.
  static const surfaceVariant = Color(0xFFE7EAE8);

  /// Bloque principal del skeleton (avatar, línea del título) durante la carga inicial.
  static const skeleton = Color(0xFFE1E4E2);

  /// Bloque más claro del skeleton (línea del subtítulo).
  static const skeletonLight = Color(0xFFECEEED);

  /// Pequeña barra para arrastrar en la parte superior del bottom sheet.
  static const sheetHandle = Color(0xFFB9C0C4);

  /// Fondo de un botón deshabilitado.
  static const disabledBackground = Color(0xFFE1E3E0);

  /// Capa oscura detrás del bottom sheet (#171A1C al 42 % de opacidad).
  static const scrim = Color(0x6B171A1C);

  // ─────────────────────────── Error ───────────────────────────

  /// Errores de validación: borde del campo, etiqueta, icono y texto del mensaje.
  static const error = Color(0xFFB3261E);

  /// Fondo del círculo detrás del icono de error de red.
  static const errorContainer = Color(0xFFF9DEDC);

  /// Color del icono sobre [errorContainer].
  static const onErrorContainer = Color(0xFF8C1D18);

  // ───────────────── Avatares con iniciales ─────────────────

  /// Avatar 1 - fondo de las iniciales .
  static const avatar1Background = Color(0xFFDDF0ED);

  /// Avatar 1 - color del texto de las iniciales
  static const avatar1Foreground = Color(0xFF0B5A53);

  /// Avatar 2 - fondo de las iniciales
  static const avatar2Background = Color(0xFFFDE7D8);

  /// Avatar 2 - color del texto de las iniciales
  static const avatar2Foreground = Color(0xFF8A3B0F);

  /// Avatar 3 - fondo de las iniciales
  static const avatar3Background = Color(0xFFE4E8FB);

  /// Avatar 3 - color del texto de las iniciales
  static const avatar3Foreground = Color(0xFF33409A);

  /// Avatar 4 - fondo de las iniciales
  static const avatar4Background = Color(0xFFF5E3EF);

  /// Avatar 4 - color del texto de las iniciales
  static const avatar4Foreground = Color(0xFF85255F);

  /// Pares de avatar como (fondo, texto)
  static const avatars = <(Color, Color)>[
    (avatar1Background, avatar1Foreground),
    (avatar2Background, avatar2Foreground),
    (avatar3Background, avatar3Foreground),
    (avatar4Background, avatar4Foreground),
  ];
}
