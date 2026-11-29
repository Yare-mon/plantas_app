import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

// Se muestra cuando una busqueda no encuentra resultados
class EstadoVacio extends StatelessWidget {
  final String mensaje;

  const EstadoVacio({super.key, this.mensaje = 'No se encontraron plantas'});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 48, color: c.textoSuave),
            const SizedBox(height: 12),
            Text(
              mensaje,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: c.textoSuave),
            ),
          ],
        ),
      ),
    );
  }
}
