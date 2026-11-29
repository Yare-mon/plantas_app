import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../providers/auth_provider.dart';
import '../widgets/boton_principal.dart';
import '../widgets/boton_tema.dart';
import '../widgets/campo_texto.dart';
import 'registro_screen.dart';

/// Pantalla de inicio de sesión.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _correo = TextEditingController();
  final _contrasena = TextEditingController();
  bool _verContrasena = false;
  bool _mantenerSesion = true;

  @override
  void dispose() {
    // Liberamos los controladores al cerrar la pantalla
    _correo.dispose();
    _contrasena.dispose();
    super.dispose();
  }

  Future<void> _entrar() async {
    // validate() revisa todos los validadores del formulario
    if (!_formKey.currentState!.validate()) return;
    await context.read<AuthProvider>().iniciarSesion(
          _correo.text,
          _contrasena.text,
          mantenerSesion: _mantenerSesion,
        );
    // Si fue correcto, PuertaScreen cambia sola al Inicio.
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Align(
                    alignment: Alignment.centerRight, child: BotonTema()),
                const SizedBox(height: 8),
                Center(
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: c.primarioClaro,
                    child: Icon(Icons.eco, size: 44, color: c.primarioOscuro),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Mi Jardín',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: c.primarioOscuro),
                ),
                const SizedBox(height: 6),
                Text(
                  'Inicia sesión para cuidar tus plantas',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: c.textoSuave),
                ),
                const SizedBox(height: 32),
                CampoTexto(
                  etiqueta: 'Correo',
                  icono: Icons.mail_outline,
                  controlador: _correo,
                  teclado: TextInputType.emailAddress,
                  validador: (valor) {
                    if (valor == null || valor.trim().isEmpty)
                      return 'Escribe tu correo';
                    if (!valor.contains('@')) return 'El correo no es válido';
                    return null;
                  },
                ),
                const SizedBox(height: 18),
                CampoTexto(
                  etiqueta: 'Contraseña',
                  icono: Icons.lock_outline,
                  controlador: _contrasena,
                  oculto: !_verContrasena,
                  validador: (valor) {
                    if (valor == null || valor.isEmpty)
                      return 'Escribe tu contraseña';
                    return null;
                  },
                  sufijo: IconButton(
                    tooltip: _verContrasena
                        ? 'Ocultar contraseña'
                        : 'Mostrar contraseña',
                    icon: Icon(
                      _verContrasena
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: c.textoSuave,
                    ),
                    onPressed: () =>
                        setState(() => _verContrasena = !_verContrasena),
                  ),
                ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  value: _mantenerSesion,
                  onChanged: (valor) =>
                      setState(() => _mantenerSesion = valor ?? false),
                  title: Text('Mantener sesión iniciada',
                      style: TextStyle(color: c.texto)),
                  activeColor: c.boton,
                  checkColor: c.textoBoton,
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                ),
                // ESTADO de error: solo aparece si el login falló
                if (auth.estado == EstadoAuth.error &&
                    auth.mensajeError != null)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: c.error.withAlpha(30),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, color: c.error),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            auth.mensajeError!,
                            style: TextStyle(
                                color: c.error, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                // ESTADO de carga: el botón muestra el círculo girando
                BotonPrincipal(
                    texto: 'Iniciar sesión',
                    cargando: auth.cargando,
                    onPressed: _entrar),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('¿No tienes cuenta?',
                        style: TextStyle(color: c.textoSuave)),
                    TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const RegistroScreen()),
                      ),
                      child: Text(
                        'Regístrate',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: c.primarioOscuro),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
