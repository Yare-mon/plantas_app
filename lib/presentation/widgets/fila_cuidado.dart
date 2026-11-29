import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// Widget 6: Fila con ícono, título y valor (ej. "Riego: 1 vez por semana").
class FilaCuidado extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String valor;

  const FilaCuidado({
    super.key,
    required this.icono,
    required this.titulo,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: c.primarioClaro,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icono, size: 20, color: c.primarioOscuro),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: TextStyle(fontSize: 12, color: c.textoSuave),
                ),
                Text(
                  valor,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: c.texto,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}