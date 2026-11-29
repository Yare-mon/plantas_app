import 'package:flutter/material.dart';
import '../../data/services/preferencias_service.dart';

/// ESTADO del tema (claro u oscuro), compartido con toda la app.
/// ChangeNotifier: cuando algo cambia llama a notifyListeners() y todas
/// las pantallas que lo escuchan se vuelven a dibujar.
class TemaProvider extends ChangeNotifier {
  final PreferenciasService _prefs = PreferenciasService();

  bool _modoOscuro = false;

  bool get modoOscuro => _modoOscuro;
  ThemeMode get themeMode => _modoOscuro ? ThemeMode.dark : ThemeMode.light;

  /// Lee el tema guardado en el teléfono (persistencia).
  Future<void> cargar() async {
    _modoOscuro = await _prefs.leerModoOscuro() ?? false;
    notifyListeners();
  }

  /// Cambia de claro a oscuro y al revés (botón sol/luna).
  Future<void> cambiarTema() async {
    await usarModoOscuro(!_modoOscuro);
  }

  /// Pone un modo específico (switch del perfil) y lo guarda.
  Future<void> usarModoOscuro(bool valor) async {
    _modoOscuro = valor;
    notifyListeners();
    await _prefs.guardarModoOscuro(valor);
  }
}