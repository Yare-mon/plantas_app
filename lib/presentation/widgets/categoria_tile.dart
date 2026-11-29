import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

///cuauadro de una categoria para la cuadricula de categoria
class CategoriaTile extends StatelessWidget {
  final String nombre;
  final IconData icono;
  final VoidCallback onTap;

  const CategoriaTile({
    super.key,
    required this.nombre,
    required this.icono,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Material(
      color: c.superficie,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: c.primarioClaro,
                child: Icon(icono, size: 28, color: c.primarioOscuro),
              ),
              const SizedBox(height: 12),
              Text(
                nombre,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: c.texto,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
