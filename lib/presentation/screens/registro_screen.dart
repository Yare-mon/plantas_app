import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../providers/auth_provider.dart';
import '../widgets/boton_principal.dart';
import '../widgets/campo_texto.dart';

/// pantalla para crear una cuenta (ahora en Supabase)
class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _correo = TextEditingController();
  final _contrasena = TextEditingController();
  final _confirmar = TextEditingController();

  @override
  void dispose() {
    _nombre.dispose();
    _correo.dispose();
    _contrasena.dispose();
    _confirmar.dispose();
    super.dispose();
  }

  Future<void> _crearCuenta() async {
    if (!_formKey.currentState!.validate()) return;
    final bool listo = await context.read<AuthProvider>().registrar(
          _nombre.text,
          _correo.text,
          _contrasena.text,
        );
    // mounted: revisa que la pantalla siga abierta después del await
    if (listo && mounted) {
      // Cerramos el registro; debajo ya está el Inicio (PuertaScreen cambió)
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final auth = context.watch<AuthProvider>();
    final bool hayError =
        auth.estado == EstadoAuth.error && auth.mensajeError != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Crear cuenta')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Crea tu cuenta para guardar tus plantas favoritas.',
                style: TextStyle(fontSize: 15, color: c.textoSuave),
              ),
              const SizedBox(height: 20),
              CampoTexto(
                etiqueta: 'Nombre',
                icono: Icons.person_outline,
                controlador: _nombre,
                validador: (valor) => (valor == null || valor.trim().isEmpty)
                    ? 'Escribe tu nombre'
                    : null,
              ),
              const SizedBox(height: 16),
              CampoTexto(
                etiqueta: 'Correo',
                icono: Icons.mail_outline,
                controlador: _correo,
                teclado: TextInputType.emailAddress,
                validador: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Escribe tu correo';
                  }
                  if (!valor.contains('@') || !valor.contains('.')) {
                    return 'El correo no es válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              CampoTexto(
                etiqueta: 'Contraseña',
                icono: Icons.lock_outline,
                controlador: _contrasena,
                oculto: true,
                validador: (valor) => (valor == null || valor.length < 6)
                    ? 'Usa al menos 6 caracteres'
                    : null,
              ),
              const SizedBox(height: 16),
              CampoTexto(
                etiqueta: 'Confirmar contraseña',
                icono: Icons.lock_outline,
                controlador: _confirmar,
                oculto: true,
                validador: (valor) => valor != _contrasena.text
                    ? 'Las contraseñas no coinciden'
                    : null,
              ),
              const SizedBox(height: 16),

              // ESTADO de error: se muestra solo si el registro falló
              if (hayError) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: c.error.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: c.error),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.error_outline, color: c.error),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          auth.mensajeError!,
                          style: TextStyle(color: c.error),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: c.primarioClaro,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(Icons.cloud_done_outlined, color: c.primarioOscuro),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Tu cuenta se guarda de forma segura en la nube.',
                        style: TextStyle(color: c.primarioOscuro),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              BotonPrincipal(
                  texto: 'Crear cuenta',
                  cargando: auth.cargando,
                  onPressed: _crearCuenta),
            ],
          ),
        ),
      ),
    );
  }
}
