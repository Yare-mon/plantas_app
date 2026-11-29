import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// Widget 12: Se muestra si el FutureBuilder tuvo un error.
class MensajeError extends StatelessWidget {
  final String mensaje;

  const MensajeError({super.key, this.mensaje = 'Error al cargar los datos'});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 48, color: c.acento),
            const SizedBox(height: 12),
            Text(
              mensaje,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: c.texto),
            ),
          ],
        ),
      ),
    );
  }
}