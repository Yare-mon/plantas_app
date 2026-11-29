import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../widgets/item_lista.dart';
import '../widgets/titulo_seccion.dart';

/// Pantalla 6: Información del proyecto y del equipo.
class AcercaDeScreen extends StatelessWidget {
  const AcercaDeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Colores del modo actual (claro u oscuro)
    final c = AppColors.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: c.primarioClaro,
                child: Icon(Icons.eco, size: 44, color: c.primarioOscuro),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                'Mi Jardín',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: c.primarioOscuro,
                ),
              ),
            ),
            Center(
              child: Text(
                'Versión 2.0.0',
                style: TextStyle(color: c.textoSuave),
              ),
            ),

            const TituloSeccion(texto: 'Proyecto'),
            Text(
              'Catálogo de plantas comunes en México hecho en Flutter para '
              'Desarrollo de Aplicaciones Móviles. Los datos se leen de un '
              'archivo JSON local.',
              style: TextStyle(fontSize: 15, height: 1.5, color: c.texto),
            ),

            const TituloSeccion(texto: 'Equipo'),
            const ItemLista(texto: 'Yaretzy Montesinos López'),
            const ItemLista(texto: 'Elisa Sánchez Coronel'),

            const TituloSeccion(texto: 'Tecnologías'),
            const ItemLista(texto: 'Flutter y Dart'),
            const ItemLista(texto: 'JSON local con FutureBuilder'),
            const ItemLista(texto: 'Provider para compartir el estado (contexto)'),
            const ItemLista(texto: 'shared_preferences para guardar datos en el teléfono'),
            const ItemLista(texto: 'Modo claro y modo oscuro'),
            const ItemLista(texto: 'Git y GitHub con Pull Requests'),
          ],
        ),
      ),
    );
  }
}