import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../providers/auth_provider.dart';
import '../providers/favoritos_provider.dart';
import '../widgets/boton_menu.dart';
import '../widgets/boton_tema.dart';
import '../widgets/ultima_vista_card.dart';
import 'acerca_de_screen.dart';
import 'busqueda_screen.dart';
import 'categorias_screen.dart';
import 'favoritos_screen.dart';
import 'lista_plantas_screen.dart';
import 'perfil_screen.dart';

/// saluda al usuario y muestra el menú.
class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  void _abrir(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    // Datos que vienen de los providers (contexto compartido)
    final usuario = context.watch<AuthProvider>().usuario;
    final int favoritas = context.watch<FavoritosProvider>().cantidad;

    return Scaffold(
      body: SafeArea(
        // SingleChildScrollView evita el overflow en pantallas pequeñas
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Avatar con iniciales: abre el perfil
                  InkWell(
                    borderRadius: BorderRadius.circular(30),
                    onTap: () => _abrir(context, const PerfilScreen()),
                    child: CircleAvatar(
                      radius: 26,
                      backgroundColor: c.boton,
                      child: Text(
                        usuario?.iniciales ?? '?',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: c.textoBoton),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hola,', style: TextStyle(color: c.textoSuave)),
                        Text(
                          usuario?.nombre ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: c.primarioOscuro),
                        ),
                      ],
                    ),
                  ),
                  const BotonTema(),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                '¿Qué planta cuidamos hoy?',
                style: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.bold, color: c.texto),
              ),
              const SizedBox(height: 6),
              Text(
                'Descubre plantas y aprende a cuidarlas en casa.',
                style: TextStyle(fontSize: 16, color: c.textoSuave),
              ),
              const SizedBox(height: 20),
              const UltimaVistaCard(),
              BotonMenu(
                icono: Icons.local_florist,
                titulo: 'Todas las plantas',
                subtitulo: 'Ver el catálogo completo',
                onTap: () => _abrir(context, const ListaPlantasScreen()),
              ),
              BotonMenu(
                icono: Icons.grid_view,
                titulo: 'Categorías',
                subtitulo: 'Interior, suculentas, colgantes...',
                onTap: () => _abrir(context, const CategoriasScreen()),
              ),
              BotonMenu(
                icono: Icons.search,
                titulo: 'Buscar',
                subtitulo: 'Encuentra una planta por su nombre',
                onTap: () => _abrir(context, const BusquedaScreen()),
              ),
              BotonMenu(
                icono: Icons.favorite_border,
                titulo: 'Mis favoritas',
                subtitulo: '$favoritas guardadas en tu teléfono',
                onTap: () => _abrir(context, const FavoritosScreen()),
              ),
              BotonMenu(
                icono: Icons.info_outline,
                titulo: 'Acerca de',
                subtitulo: 'Información del proyecto',
                onTap: () => _abrir(context, const AcercaDeScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
