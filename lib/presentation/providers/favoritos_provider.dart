import 'package:flutter/material.dart';
import '../../data/services/preferencias_service.dart';

/// ESTADO de las plantas favoritas y de la última planta vista.
/// Se guarda en el teléfono, así no se pierde al cerrar la app.
class FavoritosProvider extends ChangeNotifier {
  final PreferenciasService _prefs = PreferenciasService();

  final List<int> _ids = [];
  int? _ultimaVista;

  List<int> get ids => List.unmodifiable(_ids);
  int get cantidad => _ids.length;
  int? get ultimaVista => _ultimaVista;

  bool esFavorita(int id) => _ids.contains(id);

  /// Lee las favoritas y la última vista guardadas.
  Future<void> cargar() async {
    final guardados = await _prefs.leerFavoritos();
    _ids
      ..clear()
      ..addAll(guardados);
    _ultimaVista = await _prefs.leerUltimaVista();
    notifyListeners();
  }

  /// Si la planta es favorita la quita; si no, la agrega.
  Future<void> alternar(int id) async {
    if (_ids.contains(id)) {
      _ids.remove(id);
    } else {
      _ids.add(id);
    }
    notifyListeners();
    await _prefs.guardarFavoritos(_ids);
  }

  /// Guarda cuál fue la última planta que se abrió.
  Future<void> marcarVista(int id) async {
    _ultimaVista = id;
    notifyListeners();
    await _prefs.guardarUltimaVista(id);
  }
}