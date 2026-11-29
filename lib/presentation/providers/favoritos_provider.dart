import 'dart:async';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/services/preferencias_service.dart';

/// ESTADO de las plantas favoritas y de la última planta vista.
/// - Favoritas: en la tabla "favoritos" de Supabase (una lista por usuaria).
/// - Última vista: en el teléfono con shared_preferences.
class FavoritosProvider extends ChangeNotifier {
  final PreferenciasService _prefs = PreferenciasService();
  final SupabaseClient _db = Supabase.instance.client;
  StreamSubscription<AuthState>? _escuchaSesion;

  final List<int> _ids = [];
  int? _ultimaVista;
  bool _cargando = false;
  String? _mensajeError;

  List<int> get ids => List.unmodifiable(_ids);
  int get cantidad => _ids.length;
  int? get ultimaVista => _ultimaVista;
  bool get cargando => _cargando;
  String? get mensajeError => _mensajeError;

  bool esFavorita(int id) => _ids.contains(id);

  /// Id de la usuaria con sesión (null si nadie ha entrado)
  String? get _usuarioId => _db.auth.currentUser?.id;

  FavoritosProvider() {
    // Cuando alguien entra o sale, se recargan SUS favoritas.
    _escuchaSesion = _db.auth.onAuthStateChange.listen((estado) {
      final evento = estado.event;
      if (evento == AuthChangeEvent.signedIn ||
          evento == AuthChangeEvent.signedOut ||
          evento == AuthChangeEvent.initialSession) {
        cargar();
      }
    });
  }

  /// GET: lee las favoritas de la usuaria y la última vista del teléfono.
  Future<void> cargar() async {
    _ultimaVista = await _prefs.leerUltimaVista();

    final uid = _usuarioId;
    if (uid == null) {
      // Sin sesión: no hay favoritas que mostrar
      _ids.clear();
      notifyListeners();
      return;
    }

    _cargando = true;
    _mensajeError = null;
    notifyListeners();

    try {
      final List<dynamic> filas = await _db
          .from('favoritos')
          .select('planta_id')
          .eq('usuario_id', uid)
          .order('creado_en')
          .timeout(const Duration(seconds: 10));
      _ids
        ..clear()
        ..addAll(filas.map((f) => f['planta_id'] as int));
    } catch (e) {
      debugPrint('❌ Error al cargar favoritas: $e');
      _mensajeError = 'No se pudieron cargar tus favoritas';
    }

    _cargando = false;
    notifyListeners();
  }

  /// POST o DELETE: si la planta es favorita la quita; si no, la agrega.
  /// Se cambia primero en pantalla (rápido) y luego en la nube.
  /// Si la nube falla, se regresa al estado anterior.
  Future<void> alternar(int id) async {
    final uid = _usuarioId;
    if (uid == null) return;

    final bool eraFavorita = _ids.contains(id);
    eraFavorita ? _ids.remove(id) : _ids.add(id);
    _mensajeError = null;
    notifyListeners();

    try {
      if (eraFavorita) {
        await _db
            .from('favoritos')
            .delete()
            .eq('usuario_id', uid)
            .eq('planta_id', id);
      } else {
        // usuario_id se llena solo en la BD (default auth.uid())
        await _db.from('favoritos').insert({'planta_id': id});
      }
    } catch (e) {
      debugPrint('❌ Error al guardar favorita: $e');
      // Deshacer el cambio porque no se guardó en la nube
      eraFavorita ? _ids.add(id) : _ids.remove(id);
      _mensajeError = 'Sin conexión: no se guardó el cambio';
      notifyListeners();
    }
  }

  /// Guarda cuál fue la última planta que se abrió (solo en el teléfono).
  Future<void> marcarVista(int id) async {
    _ultimaVista = id;
    notifyListeners();
    await _prefs.guardarUltimaVista(id);
  }

  @override
  void dispose() {
    _escuchaSesion?.cancel();
    super.dispose();
  }
}
