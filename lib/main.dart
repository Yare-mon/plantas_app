import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/app_theme.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/tema_provider.dart';
import 'presentation/screens/puerta_screen.dart';

Future<void> main() async {
  //  para leer shared_preferences antes de runApp
  WidgetsFlutterBinding.ensureInitialized();

  // se carga ekel tema guardado antes de de mostrar la app
  final tema = TemaProvider();
  await tema.cargar();

  // se vesia si hay una si hay sesión guardada (sin await: mientras tanto
  // PuertaScreen muestra el estado "verificando")
  final auth = AuthProvider();
  auth.verificarSesion();

  runApp(
    // MultiProvider pone los providers ARRIBA de toda la app:
    // cualquier pantalla los puede leer con su context.
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: tema),
        ChangeNotifierProvider.value(value: auth),
      ],
      child: const MiJardinApp(),
    ),
  );
}

/// Punto de entrada de la app: define los temas y la primera pantalla.
class MiJardinApp extends StatelessWidget {
  const MiJardinApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Escuchamos el tema: si cambia, toda la app se redibuja
    final tema = context.watch<TemaProvider>();
    return MaterialApp(
      title: 'Mi Jardín',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.claro,
      darkTheme: AppTheme.oscuro,
      themeMode: tema.themeMode,
      // PuertaScreen decide si mostrar el Login o el Inicio
      home: const PuertaScreen(),
    );
  }
}
