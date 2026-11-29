import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../providers/favoritos_provider.dart';

/// Widget: corazón para agregar o quitar una planta de favoritas.
class BotonFavorito extends StatelessWidget {
  final int plantaId;
  final Color? colorFondo; // opcional, para ponerlo sobre la foto

  const BotonFavorito({super.key, required this.plantaId, this.colorFondo});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final bool favorita = context.watch<FavoritosProvider>().esFavorita(plantaId);

    return IconButton(
      tooltip: favorita ? 'Quitar de favoritas' : 'Agregar a favoritas',
      style: colorFondo == null ? null : IconButton.styleFrom(backgroundColor: colorFondo),
      icon: Icon(
        favorita ? Icons.favorite : Icons.favorite_border,
        color: favorita ? c.acento : c.textoSuave,
      ),
      onPressed: () => context.read<FavoritosProvider>().alternar(plantaId),
    );
  }
}