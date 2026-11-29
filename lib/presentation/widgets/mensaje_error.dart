import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// Widget 12: Se muestra si el FutureBuilder tuvo un error.
/// Si recibe onReintentar, muestra un botón para volver a intentarlo.
class MensajeError extends StatelessWidget {
  final String mensaje;
  final VoidCallback? onReintentar;

  const MensajeError({
    super.key,
    this.mensaje = 'No se pudieron cargar los datos.\nRevisa tu conexión a internet.',
    this.onReintentar,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded, size: 56, color: c.acento),
            const SizedBox(height: 12),
            Text(
              mensaje,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: c.texto),
            ),
            // El botón solo aparece si la pantalla manda onReintentar
            if (onReintentar != null) ...[
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: onReintentar,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}