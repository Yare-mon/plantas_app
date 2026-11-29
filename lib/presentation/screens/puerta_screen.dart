import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/mensaje_cargando.dart';
import 'inicio_screen.dart';
import 'login_screen.dart';

class PuertaScreen extends StatelessWidget {
  const PuertaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    switch (auth.estado) {
      case EstadoAuth.verificando:
        return const Scaffold(
            body: MensajeCargando(texto: 'Abriendo Mi Jardín...'));
      case EstadoAuth.conSesion:
        return const InicioScreen();
      default:
        return const LoginScreen();
    }
  }
}
