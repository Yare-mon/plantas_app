import 'package:flutter/material.dart';
import '../../data/models/planta.dart';
import '../../data/services/planta_service.dart';
import '../widgets/lista_plantas.dart';
import '../widgets/mensaje_cargando.dart';
import '../widgets/mensaje_error.dart';

/// Pantalla que muestra todas las plantas (desde la API de Supabase)
class ListaPlantasScreen extends StatefulWidget {
  const ListaPlantasScreen({super.key});

  @override
  State<ListaPlantasScreen> createState() => _ListaPlantasScreenState();
}

class _ListaPlantasScreenState extends State<ListaPlantasScreen> {
  final PlantaService _servicio = PlantaService();
  late Future<List<Planta>> _plantas;

  @override
  void initState() {
    super.initState();
    // Se pide UNA vez al abrir (antes se pedía en cada build)
    _plantas = _servicio.cargarPlantas();
  }

  /// Vuelve a pedir las plantas a la API
  Future<void> _recargar() async {
    setState(() {
      _plantas = _servicio.cargarPlantas();
    });
    await _plantas.catchError((_) => <Planta>[]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todas las plantas')),
      body: FutureBuilder<List<Planta>>(
        future: _plantas,
        builder: (context, snapshot) {
          // 1. Mientras carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const MensajeCargando(texto: 'Cargando plantas...');
          }
          // 2. Si hubo error (por ejemplo, sin internet)
          if (snapshot.hasError) {
            return MensajeError(
              mensaje: 'No se pudieron cargar las plantas.\n'
                  'Revisa tu conexión a internet.',
              onReintentar: _recargar,
            );
          }
          // 3. Cuando ya hay datos: se puede jalar hacia abajo para recargar
          final plantas = snapshot.data!;
          return RefreshIndicator(
            onRefresh: _recargar,
            child: ListaPlantas(plantas: plantas),
          );
        },
      ),
    );
  }
}