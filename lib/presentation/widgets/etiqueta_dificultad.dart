import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// Widget 2: etiqueta de color de acuerdo a la dificultad
class EtiquetaDificultad extends StatelessWidget {
  final String dificultad;

  const EtiquetaDificultad({super.key, required this.dificultad});

  // recibe la paleta para elegir el color del modo actual
  Color _colorFondo(Paleta c) {
    switch (dificultad) {
      case 'Fácil':
        return c.facil;
      case 'Media':
        return c.media;
      default:
        return c.dificil;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _colorFondo(c),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        dificultad,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: c.texto,
        ),
      ),
    );
  }
}
