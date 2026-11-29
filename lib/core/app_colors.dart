import 'package:flutter/material.dart';

/// Un juego completo de colores. La app tiene dos: claro y oscuro.
class Paleta {
  final Color primario;
  final Color primarioOscuro; // títulos
  final Color primarioClaro; // fondos de íconos
  final Color fondo;
  final Color superficie; // tarjetas
  final Color texto;
  final Color textoSuave;
  final Color acento; // corazón de favoritas
  final Color borde;
  final Color boton;
  final Color textoBoton;
  final Color error;
  final Color facil;
  final Color media;
  final Color dificil;

  const Paleta({
    required this.primario,
    required this.primarioOscuro,
    required this.primarioClaro,
    required this.fondo,
    required this.superficie,
    required this.texto,
    required this.textoSuave,
    required this.acento,
    required this.borde,
    required this.boton,
    required this.textoBoton,
    required this.error,
    required this.facil,
    required this.media,
    required this.dificil,
  });
}

/// Colores de la app.
class AppColors {
  // Paleta del MODO CLARO (los mismos colores que ya usaba la app)
  static const Paleta claro = Paleta(
    primario: Color(0xFF6B8F71), // verde salvia
    primarioOscuro: Color(0xFF3E5641), // verde bosque
    primarioClaro: Color(0xFFDCE8DD),
    fondo: Color(0xFFF6F4EE), // crema
    superficie: Color(0xFFFFFFFF),
    texto: Color(0xFF2F3A32),
    textoSuave: Color(0xFF5C6A5F),
    acento: Color(0xFFB5714F), // terracota
    borde: Color(0xFFE3E0D6),
    boton: Color(0xFF3E5641),
    textoBoton: Color(0xFFFFFFFF),
    error: Color(0xFFB3261E),
    facil: Color(0xFFDCEBDD),
    media: Color(0xFFF3E6C9),
    dificil: Color(0xFFF2D4CC),
  );

  // Paleta del MODO OSCURO
  static const Paleta oscuro = Paleta(
    primario: Color(0xFF8DB596),
    primarioOscuro: Color(0xFFCFE3D2), // en oscuro los títulos son claros
    primarioClaro: Color(0xFF2A3A2E),
    fondo: Color(0xFF131814),
    superficie: Color(0xFF1E2520),
    texto: Color(0xFFE8EDE9),
    textoSuave: Color(0xFFA9B5AC),
    acento: Color(0xFFE0A887),
    borde: Color(0xFF2E3830),
    boton: Color(0xFF8DB596),
    textoBoton: Color(0xFF0F1A12),
    error: Color(0xFFF2B8B5),
    facil: Color(0xFF2B4430),
    media: Color(0xFF4A3F24),
    dificil: Color(0xFF4D2C27),
  );

  /// Regresa la paleta del modo actual. Lee el tema desde el CONTEXT:
  /// si la app está en modo oscuro, da los colores oscuros.
  /// Uso: final c = AppColors.of(context);  y luego  c.texto, c.fondo...
  static Paleta of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? oscuro : claro;
  }

  // Colores fijos de antes (modo claro). Se dejan para que el código viejo
  // siga funcionando mientras lo cambiamos a AppColors.of(context).
  static const Color primario = Color(0xFF6B8F71);
  static const Color primarioOscuro = Color(0xFF3E5641);
  static const Color primarioClaro = Color(0xFFDCE8DD);
  static const Color fondo = Color(0xFFF6F4EE);
  static const Color superficie = Color(0xFFFFFFFF);
  static const Color texto = Color(0xFF2F3A32);
  static const Color textoSuave = Color(0xFF5C6A5F);
  static const Color acento = Color(0xFFB5714F);
  static const Color facil = Color(0xFFDCEBDD);
  static const Color media = Color(0xFFF3E6C9);
  static const Color dificil = Color(0xFFF2D4CC);
}