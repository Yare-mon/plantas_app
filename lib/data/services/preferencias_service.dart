import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/usuario.dart';

/// PERSISTENCIA

class PreferenciasService {
  static const String _llaveModoOscuro = 'modo_oscuro';
  static const String _llaveUsuario = 'usuario_registrado';
  static const String _llaveSesionActiva = 'sesion_activa';
  static const String _llaveFavoritos = 'favoritos';
  static const String _llaveUltimaVista = 'ultima_vista';

  Future<SharedPreferences> _abrir() => SharedPreferences.getInstance();

  // ---------- Tema ----------
  Future<bool?> leerModoOscuro() async {
    final prefs = await _abrir();
    return prefs.getBool(_llaveModoOscuro);
  }

  Future<void> guardarModoOscuro(bool valor) async {
    final prefs = await _abrir();
    await prefs.setBool(_llaveModoOscuro, valor);
  }

  // ---------- Usuario ----------
  Future<Usuario?> leerUsuario() async {
    final prefs = await _abrir();
    final String? texto = prefs.getString(_llaveUsuario);
    if (texto == null) return null;
    return Usuario.fromJson(jsonDecode(texto) as Map<String, dynamic>);
  }

  Future<void> guardarUsuario(Usuario usuario) async {
    final prefs = await _abrir();
    await prefs.setString(_llaveUsuario, jsonEncode(usuario.toJson()));
  }

  // ---------- Sesión ----------
  Future<bool> leerSesionActiva() async {
    final prefs = await _abrir();
    return prefs.getBool(_llaveSesionActiva) ?? false;
  }

  Future<void> guardarSesionActiva(bool valor) async {
    final prefs = await _abrir();
    await prefs.setBool(_llaveSesionActiva, valor);
  }

  // ---------- Favoritas ----------
  Future<List<int>> leerFavoritos() async {
    final prefs = await _abrir();
    final List<String> lista = prefs.getStringList(_llaveFavoritos) ?? [];
    return lista.map((texto) => int.parse(texto)).toList();
  }

  Future<void> guardarFavoritos(List<int> ids) async {
    final prefs = await _abrir();
    await prefs.setStringList(
      _llaveFavoritos,
      ids.map((id) => id.toString()).toList(),
    );
  }

  // ---------- Última planta vista ----------
  Future<int?> leerUltimaVista() async {
    final prefs = await _abrir();
    return prefs.getInt(_llaveUltimaVista);
  }

  Future<void> guardarUltimaVista(int id) async {
    final prefs = await _abrir();
    await prefs.setInt(_llaveUltimaVista, id);
  }
}
