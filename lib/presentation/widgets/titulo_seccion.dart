import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// Widget 7: Título de sección con una línea debajo.
class TituloSeccion extends StatelessWidget {
  final String texto;

  const TituloSeccion({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    // Colores del modo actual (claro u oscuro), leídos del context
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            texto.toUpperCase(),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: c.primarioOscuro,
            ),
          ),
          const SizedBox(height: 6),
          Container(width: 40, height: 3, color: c.acento),
        ],
      ),
    );
  }
}