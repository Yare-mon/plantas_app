import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../providers/auth_provider.dart';
import '../providers/favoritos_provider.dart';
import '../providers/tema_provider.dart';
import '../widgets/titulo_seccion.dart';

///  datos del usuario, modo oscuro y cerrar sesion
class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  Future<void> _confirmarCerrarSesion(BuildContext context) async {
    final bool? salir = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Seguro que quieres salir?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Salir')),
        ],
      ),
    );
    if (salir == true && context.mounted) {
      // guardamos el provider ANTES de salir de esta pantalla
      final auth = context.read<AuthProvider>();
      // regresamos hasta la primera pantalla y cerramos la sesión:
      // puertaScreen mostrara el Login
      Navigator.popUntil(context, (ruta) => ruta.isFirst);
      await auth.cerrarSesion();
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    // Leemos los TRES providers: así se ve cómo el context comparte el estado
    final usuario = context.watch<AuthProvider>().usuario;
    final tema = context.watch<TemaProvider>();
    final favoritos = context.watch<FavoritosProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Mi perfil')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 42,
              backgroundColor: c.boton,
              child: Text(
                usuario?.iniciales ?? '?',
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: c.textoBoton),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            usuario?.nombre ?? '',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold, color: c.texto),
          ),
          Text(
            usuario?.correo ?? '',
            textAlign: TextAlign.center,
            style: TextStyle(color: c.textoSuave),
          ),
          const TituloSeccion(texto: 'Apariencia'),
          SwitchListTile(
            value: tema.modoOscuro,
            onChanged: (valor) =>
                context.read<TemaProvider>().usarModoOscuro(valor),
            title: Text('Modo oscuro', style: TextStyle(color: c.texto)),
            secondary: Icon(
              tema.modoOscuro
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
              color: c.primarioOscuro,
            ),
            contentPadding: EdgeInsets.zero,
          ),
          const TituloSeccion(texto: 'Datos guardados'),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.favorite_border, color: c.primarioOscuro),
            title: Text('Plantas favoritas', style: TextStyle(color: c.texto)),
            trailing: Text(
              '${favoritos.cantidad}',
              style: TextStyle(fontWeight: FontWeight.bold, color: c.texto),
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => _confirmarCerrarSesion(context),
            icon: Icon(Icons.logout, color: c.error),
            label: Text('Cerrar sesión',
                style: TextStyle(color: c.error, fontWeight: FontWeight.bold)),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              side: BorderSide(color: c.error, width: 1.5),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
    );
  }
}
