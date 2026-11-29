import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/models/usuario.dart';
import '../../data/services/preferencias_service.dart';

///  ESTADOS
enum EstadoAuth {
  verificando, // al abrir la app: revisando si hay sesión guardada
  sinSesion, // hay que mostrar el login
  cargando, // se está iniciando sesión o registrando
  conSesion, // ya entró: se muestra el inicio
  error, // correo o contraseña incorrectos, sin internet, etc.
}

/// ESTADO de la sesión, ahora con Supabase Auth (login en la nube)
class AuthProvider extends ChangeNotifier {
  final PreferenciasService _prefs = PreferenciasService();

  /// Cliente de Supabase para autenticación
  GoTrueClient get _auth => Supabase.instance.client.auth;

  EstadoAuth _estado = EstadoAuth.verificando;
  Usuario? _usuario;
  String? _mensajeError;

  EstadoAuth get estado => _estado;
  Usuario? get usuario => _usuario;
  String? get mensajeError => _mensajeError;
  bool get cargando => _estado == EstadoAuth.cargando;

  /// Al abrir la app: Supabase guarda la sesión solo en el teléfono.
  /// Si la usuaria NO marcó "Mantener sesión", la cerramos.
  Future<void> verificarSesion() async {
    final Session? sesion = _auth.currentSession;
    final bool mantener = await _prefs.leerSesionActiva();

    if (sesion != null && mantener) {
      _usuario = Usuario.desdeSupabase(sesion.user);
      _estado = EstadoAuth.conSesion;
    } else {
      if (sesion != null) await _cerrarEnSupabase();
      _estado = EstadoAuth.sinSesion;
    }
    notifyListeners();
  }

  /// Crea la cuenta en Supabase. El nombre se guarda en los metadatos.
  Future<bool> registrar(
      String nombre, String correo, String contrasena) async {
    _iniciarCarga();
    try {
      final respuesta = await _auth.signUp(
        email: correo.trim().toLowerCase(),
        password: contrasena,
        data: {'nombre': nombre.trim()},
      );

      final User? user = respuesta.user;
      if (user == null || respuesta.session == null) {
        debugPrint('⚠️ Registro sin sesión: ¿Confirm email sigue activo?');
        return _fallar('No se pudo crear la cuenta. Intenta de nuevo.');
      }

      await _prefs.guardarSesionActiva(true);
      _usuario = Usuario.desdeSupabase(user);
      _estado = EstadoAuth.conSesion;
      notifyListeners();
      return true;
    } on AuthException catch (e) {
      debugPrint('❌ Error de Supabase (registro): ${e.code} - ${e.message}');
      return _fallar(_traducirError(e));
    } catch (e) {
      debugPrint('❌ Error desconocido (registro): $e');
      return _fallar('Sin conexión. Revisa tu internet.');
    }
  }

  /// Inicia sesión con correo y contraseña en Supabase.
  Future<bool> iniciarSesion(
    String correo,
    String contrasena, {
    required bool mantenerSesion,
  }) async {
    _iniciarCarga();
    try {
      final respuesta = await _auth.signInWithPassword(
        email: correo.trim().toLowerCase(),
        password: contrasena,
      );

      await _prefs.guardarSesionActiva(mantenerSesion);
      _usuario = Usuario.desdeSupabase(respuesta.user!);
      _estado = EstadoAuth.conSesion;
      notifyListeners();
      return true;
    } on AuthException catch (e) {
      debugPrint('❌ Error de Supabase (registro): ${e.code} - ${e.message}');
      return _fallar(_traducirError(e));
    } catch (e) {
      debugPrint('❌ Error desconocido (registro): $e');
      return _fallar('Sin conexión. Revisa tu internet.');
    }
  }

  /// Cierra la sesión. La cuenta sigue en Supabase para volver a entrar.
  Future<void> cerrarSesion() async {
    await _cerrarEnSupabase();
    await _prefs.guardarSesionActiva(false);
    _usuario = null;
    _estado = EstadoAuth.sinSesion;
    notifyListeners();
  }

  // ---------- Ayudantes privados ----------

  void _iniciarCarga() {
    _estado = EstadoAuth.cargando;
    _mensajeError = null;
    notifyListeners();
  }

  bool _fallar(String mensaje) {
    _estado = EstadoAuth.error;
    _mensajeError = mensaje;
    notifyListeners();
    return false;
  }

  /// Si no hay internet, igual se borra la sesión del teléfono.
  Future<void> _cerrarEnSupabase() async {
    try {
      await _auth.signOut();
    } catch (_) {}
  }

  /// Convierte los errores de Supabase (en inglés) a mensajes en español.
  String _traducirError(AuthException e) {
    if (e is AuthRetryableFetchException) {
      return 'Sin conexión. Revisa tu internet.';
    }
    switch (e.code) {
      case 'invalid_credentials':
        return 'Correo o contraseña incorrectos';
      case 'user_already_exists':
      case 'email_exists':
        return 'Ese correo ya está registrado';
      case 'weak_password':
        return 'La contraseña debe tener al menos 6 caracteres';
      case 'email_address_invalid':
        return 'Escribe un correo válido';
      case 'over_request_rate_limit':
      case 'over_email_send_rate_limit':
        return 'Demasiados intentos. Espera un momento.';
      default:
        return e.message;
    }
  }
}
