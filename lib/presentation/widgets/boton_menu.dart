import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// boton grande del menu de inicio
class BotonMenu extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String subtitulo;
  final VoidCallback onTap;

  const BotonMenu({
    super.key,
    required this.icono,
    required this.titulo,
    required this.subtitulo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Card(
      color: c.superficie,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: c.primarioClaro,
          child: Icon(icono, color: c.primarioOscuro),
        ),
        title: Text(
          titulo,
          style: TextStyle(fontWeight: FontWeight.bold, color: c.texto),
        ),
        subtitle: Text(subtitulo, style: TextStyle(color: c.textoSuave)),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: c.textoSuave),
        onTap: onTap,
      ),
    );
  }
}
