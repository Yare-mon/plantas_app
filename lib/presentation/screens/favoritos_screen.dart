import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../data/models/planta.dart';
import '../../data/services/planta_service.dart';
import '../providers/favoritos_provider.dart';
import '../widgets/lista_plantas.dart';
import '../widgets/mensaje_cargando.dart';
import '../widgets/mensaje_error.dart';

/// Pantalla: las plantas que el usuario marcó con el corazón.
class FavoritosScreen extends StatefulWidget {
  const FavoritosScreen({super.key});

  @override
  State<FavoritosScreen> createState() => _FavoritosScreenState();
}

class _FavoritosScreenState extends State<FavoritosScreen> {
  late Future<List<Planta>> _futurePlantas;

  @override
  void initState() {
    super.initState();
    _futurePlantas = PlantaService().cargarPlantas();
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    // watch: si se quita un corazón, la lista se actualiza sola
    final favoritos = context.watch<FavoritosProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Mis favoritas')),
      body: FutureBuilder<List<Planta>>(
        future: _futurePlantas,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const MensajeCargando(texto: 'Cargando favoritas...');
          }
          if (snapshot.hasError) {
            return const MensajeError();
          }

          final plantas = snapshot.data!
              .where((planta) => favoritos.esFavorita(planta.id))
              .toList();

          // ESTADO vacío: todavía no hay favoritas
          if (plantas.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: c.primarioClaro,
                      child: Icon(Icons.favorite_border, size: 30, color: c.primarioOscuro),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Aún no tienes favoritas',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: c.texto),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Toca el corazón de una planta para guardarla aquí.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: c.textoSuave),
                    ),
                  ],
                ),
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
                child: Text(
                  '${plantas.length} plantas guardadas',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: c.texto),
                ),
              ),
              Expanded(child: ListaPlantas(plantas: plantas)),
            ],
          );
        },
      ),
    );
  }
}