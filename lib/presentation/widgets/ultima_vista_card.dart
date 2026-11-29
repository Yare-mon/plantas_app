import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../data/models/planta.dart';
import '../../data/services/planta_service.dart';
import '../providers/favoritos_provider.dart';
import '../screens/detalle_planta_screen.dart';

/// (persistencia)

class UltimaVistaCard extends StatefulWidget {
  const UltimaVistaCard({super.key});

  @override
  State<UltimaVistaCard> createState() => _UltimaVistaCardState();
}

class _UltimaVistaCardState extends State<UltimaVistaCard> {
  late Future<List<Planta>> _futurePlantas;

  @override
  void initState() {
    super.initState();
    _futurePlantas = PlantaService().cargarPlantas();
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final int? id = context.watch<FavoritosProvider>().ultimaVista;
    if (id == null) return const SizedBox.shrink();

    return FutureBuilder<List<Planta>>(
      future: _futurePlantas,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox.shrink();
        final encontradas = snapshot.data!.where((p) => p.id == id).toList();
        if (encontradas.isEmpty) return const SizedBox.shrink();
        final planta = encontradas.first;

        return Card(
          color: c.primarioClaro,
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 20),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(
              backgroundColor: c.superficie,
              child: Icon(Icons.eco, color: c.primarioOscuro),
            ),
            title: Text('Viste por última vez',
                style: TextStyle(fontSize: 13, color: c.primarioOscuro)),
            subtitle: Text(
              planta.nombre,
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: c.primarioOscuro),
            ),
            trailing: Icon(Icons.arrow_forward_ios,
                size: 16, color: c.primarioOscuro),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => DetallePlantaScreen(planta: planta)),
            ),
          ),
        );
      },
    );
  }
}
