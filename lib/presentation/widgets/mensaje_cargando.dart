import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// Widget 11: Se muestra mientras el FutureBuilder espera los datos.
class MensajeCargando extends StatelessWidget {
  final String texto;

  const MensajeCargando({super.key, this.texto = 'Cargando...'});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: c.primario),
          const SizedBox(height: 16),
          Text(texto, style: TextStyle(color: c.textoSuave)),
        ],
      ),
    );
  }
}