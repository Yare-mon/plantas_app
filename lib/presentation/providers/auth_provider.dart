import 'package:flutter/material.dart';
import '../../data/models/usuario.dart';
import '../../data/services/preferencias_service.dart';

///  ESTADOS
enum EstadoAuth {
  verificando, // al abrir la app: revisando si hay sesión guardada
  sinSesion, // hay que mostrar el login
  cargando, // se está iniciando sesión o registrando
  conSesion, // ya entró: se muestra el inicio
  error, // correo o contraseña incorrectos
}

/// ESTADO de la sesion
class AuthProvider extends ChangeNotifier {
  final PreferenciasService _prefs = PreferenciasService();

  EstadoAuth _estado = EstadoAuth.verificando;
  Usuario? _usuario;
  String? _mensajeError;

  EstadoAuth get estado => _estado;
  Usuario? get usuario => _usuario;
  String? get mensajeError => _mensajeError;
  bool get cargando => _estado == EstadoAuth.cargando;

  Future<void> verificarSesion() async {
    final Usuario? guardado = await _prefs.leerUsuario();
    final bool activa = await _prefs.leerSesionActiva();
    if (guardado != null && activa) {
      _usuario = guardado;
      _estado = EstadoAuth.conSesion;
    } else {
      _estado = EstadoAuth.sinSesion;
    }
    notifyListeners();
  }

  /// crea la cuenta y la guarda en
  Future<bool> registrar(
      String nombre, String correo, String contrasena) async {
    _estado = EstadoAuth.cargando;
    _mensajeError = null;
    notifyListeners();

    // pequeña espera para que se vea el estado cargando
    await Future.delayed(const Duration(milliseconds: 600));

    final usuario = Usuario(
      nombre: nombre.trim(),
      correo: correo.trim().toLowerCase(),
      contrasena: contrasena,
    );
    await _prefs.guardarUsuario(usuario);
    await _prefs.guardarSesionActiva(true);

    _usuario = usuario;
    _estado = EstadoAuth.conSesion;
    notifyListeners();
    return true;
  }

  /// compara lo escrito con el usuario guardado.
  Future<bool> iniciarSesion(
    String correo,
    String contrasena, {
    required bool mantenerSesion,
  }) async {
    _estado = EstadoAuth.cargando;
    _mensajeError = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 600));

    final Usuario? guardado = await _prefs.leerUsuario();
    final bool correcto = guardado != null &&
        guardado.correo == correo.trim().toLowerCase() &&
        guardado.contrasena == contrasena;

    if (!correcto) {
      _estado = EstadoAuth.error;
      _mensajeError = 'Correo o contraseña incorrectos';
      notifyListeners();
      return false;
    }

    await _prefs.guardarSesionActiva(mantenerSesion);
    _usuario = guardado;
    _estado = EstadoAuth.conSesion;
    notifyListeners();
    return true;
  }

  /// cierra la sesión. La cuenta sigue guardada para volver a entrar.
  Future<void> cerrarSesion() async {
    await _prefs.guardarSesionActiva(false);
    _usuario = null;
    _estado = EstadoAuth.sinSesion;
    notifyListeners();
  }
}
