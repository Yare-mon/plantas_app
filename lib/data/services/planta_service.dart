import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/planta.dart';

/// Esta clase consume la API REST de Supabase para obtener las plantas.
/// Antes leía assets/data/plantas.json; ahora los datos vienen de la
/// tabla "plantas" de la base de datos en la nube.
class PlantaService {
  /// Cliente de Supabase (ya inicializado en main.dart)
  final SupabaseClient _db = Supabase.instance.client;

  /// Columnas que pedimos. La parte "nombreCientifico:nombre_cientifico"
  /// es un ALIAS: la columna en la BD se llama nombre_cientifico, pero
  /// la recibimos como nombreCientifico para que Planta.fromJson no cambie.
  static const String _columnas =
      'id, nombre, nombreCientifico:nombre_cientifico, categoria, imagen, '
      'descripcion, dificultad, luz, riego, aptaMascotas:apta_mascotas, cuidados';

  /// Si la API no responde en este tiempo, se muestra el estado de error
  static const Duration _limite = Duration(seconds: 10);

  /// GET /plantas  -> todas las plantas ordenadas por id
  Future<List<Planta>> cargarPlantas() async {
    final List<dynamic> datos = await _db
        .from('plantas')
        .select(_columnas)
        .order('id')
        .timeout(_limite);
    return datos.map((json) => Planta.fromJson(json)).toList();
  }

  /// GET /plantas?categoria=eq.X  -> el filtro lo hace la base de datos
  Future<List<Planta>> cargarPorCategoria(String categoria) async {
    final List<dynamic> datos = await _db
        .from('plantas')
        .select(_columnas)
        .eq('categoria', categoria)
        .order('id')
        .timeout(_limite);
    return datos.map((json) => Planta.fromJson(json)).toList();
  }

  /// GET /plantas?select=categoria  -> solo pide la columna categoria
  /// y quita los repetidos (toSet), respetando el orden por id
  Future<List<String>> cargarCategorias() async {
    final List<dynamic> datos = await _db
        .from('plantas')
        .select('categoria')
        .order('id')
        .timeout(_limite);
    return datos.map((fila) => fila['categoria'] as String).toSet().toList();
  }
}