import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/tema_provider.dart';

/// Widget: botón sol/luna para cambiar entre modo claro y oscuro.
class BotonTema extends StatelessWidget {
  const BotonTema({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: escucha el provider; si cambia el tema, el botón se redibuja.
    final tema = context.watch<TemaProvider>();
    return IconButton(
      tooltip: tema.modoOscuro ? 'Cambiar a modo claro' : 'Cambiar a modo oscuro',
      icon: Icon(tema.modoOscuro ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
      // read: solo usa el provider para llamar a una función (no escucha).
      onPressed: () => context.read<TemaProvider>().cambiarTema(),
    );
  }
}