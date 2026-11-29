import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// W indica si la planta es segura para perros y gatos
class BadgeMascotas extends StatelessWidget {
  final bool aptaMascotas;

  const BadgeMascotas({super.key, required this.aptaMascotas});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final String texto =
        aptaMascotas ? 'Apta para mascotas' : 'Tóxica para mascotas';
    final IconData icono =
        aptaMascotas ? Icons.pets : Icons.warning_amber_rounded;
    final Color color = aptaMascotas ? c.primario : c.acento;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            texto,
            style: TextStyle(
                fontSize: 12, color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
