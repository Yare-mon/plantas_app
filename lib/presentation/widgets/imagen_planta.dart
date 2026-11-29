import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// Widget 1: Imagen remota con indicador de carga y respaldo si falla.
class ImagenPlanta extends StatelessWidget {
  final String url;
  final double? alto;
  final double? ancho;
  final double radio;

  const ImagenPlanta({
    super.key,
    required this.url,
    this.alto,
    this.ancho,
    this.radio = 0,
  });

  @override
  Widget build(BuildContext context) {
    // Colores del modo actual (claro u oscuro)
    final c = AppColors.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(radio),
      child: Image.network(
        url,
        height: alto,
        width: ancho,
        fit: BoxFit.cover,
        // Wikimedia pide que cada app se identifique con un nombre
        headers: const {
          'User-Agent': 'MiJardin/2.0 (proyecto escolar Flutter)'
        },
        // Mientras descarga la imagen mostramos un fondo con un indicador
        loadingBuilder: (context, child, progreso) {
          if (progreso == null) return child;
          return Container(
            height: alto,
            width: ancho,
            color: c.primarioClaro,
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: c.primario,
              ),
            ),
          );
        },
        // Si no hay internet o la URL falla, mostramos un ícono de planta
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: alto,
            width: ancho,
            color: c.primarioClaro,
            child: Icon(
              Icons.local_florist_outlined,
              color: c.primario,
              size: 40,
            ),
          );
        },
      ),
    );
  }
}
