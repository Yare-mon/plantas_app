import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Temas de la aplicación: uno claro y uno oscuro.
class AppTheme {
  static ThemeData get claro => _crear(AppColors.claro, Brightness.light);
  static ThemeData get oscuro => _crear(AppColors.oscuro, Brightness.dark);

  // Se deja por compatibilidad con el código anterior.
  static ThemeData get tema => claro;

  // Una sola función arma los dos temas, solo cambia la paleta.
  static ThemeData _crear(Paleta c, Brightness brillo) {
    return ThemeData(
      useMaterial3: true,
      brightness: brillo,
      colorScheme: ColorScheme.fromSeed(
        seedColor: c.primario,
        brightness: brillo,
        surface: c.fondo,
      ),
      scaffoldBackgroundColor: c.fondo,
      appBarTheme: AppBarTheme(
        backgroundColor: c.fondo,
        foregroundColor: c.primarioOscuro,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: c.primarioOscuro,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: c.boton,
          foregroundColor: c.textoBoton,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      dividerColor: c.borde,
    );
  }
}