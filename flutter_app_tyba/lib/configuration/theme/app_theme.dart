import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';

final appTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.background,
  elevatedButtonTheme: _elevatedButtonTheme(),
  textTheme: _textTheme(),
  progressIndicatorTheme: _progressIndicatorTheme(),
  dividerTheme: _dividerTheme(),
  textSelectionTheme: _textSelectionTheme(),
);

//! Tema del botón elevado
ElevatedButtonThemeData? _elevatedButtonTheme() {
  return ElevatedButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColors.disabledBackground;
        }
        return AppColors.primary;
      }),
    ),
  );
}

//! Tema del circulo de carga
ProgressIndicatorThemeData? _progressIndicatorTheme() {
  return ProgressIndicatorThemeData(color: AppColors.primary);
}

//! Tema del divider
DividerThemeData? _dividerTheme() {
  return DividerThemeData(color: AppColors.surfaceVariant);
}

//! Tema del input de texto, texto seleccionado, etc
TextSelectionThemeData? _textSelectionTheme() {
  return TextSelectionThemeData(
    cursorColor: AppColors.primary,
    selectionColor: AppColors.primaryContainer,
    selectionHandleColor: AppColors.primary,
  );
}

//! Tema del texto
TextTheme? _textTheme() {
  final mainTxtColor = AppColors.onSurface;

  return TextTheme(
    displayLarge: TextStyle(
      fontSize: 57,
      fontWeight: FontWeight.bold,
      color: mainTxtColor,
    ),
    displayMedium: TextStyle(
      fontSize: 45,
      fontWeight: FontWeight.w400,
      color: mainTxtColor,
    ),
    displaySmall: TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.w400,
      color: mainTxtColor,
    ),

    headlineLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w600,
      color: mainTxtColor,
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w600,
      color: mainTxtColor,
    ),
    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: mainTxtColor,
    ),

    titleLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w500,
      color: mainTxtColor,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: mainTxtColor,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: mainTxtColor,
    ),

    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: mainTxtColor,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: mainTxtColor,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: mainTxtColor,
    ),

    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: mainTxtColor,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: mainTxtColor,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      color: mainTxtColor,
    ),
  );
}
