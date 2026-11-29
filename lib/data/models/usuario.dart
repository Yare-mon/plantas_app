import 'package:supabase_flutter/supabase_flutter.dart';

class Usuario {
  final String nombre;
  final String correo;

  /// Ya no se usa con Supabase: la contraseña se queda en el servidor.
  /// Se deja con valor vacío para no romper el código anterior.
  final String contrasena;

  Usuario({
    required this.nombre,
    required this.correo,
    this.contrasena = '',
  });

  /// Crea un Usuario a partir del usuario que regresa Supabase Auth.
  /// El nombre se guarda en los "metadatos" del usuario al registrarse.
  factory Usuario.desdeSupabase(User user) {
    return Usuario(
      nombre: (user.userMetadata?['nombre'] as String?) ?? 'Usuaria',
      correo: user.email ?? '',
    );
  }

  // convierte el map guardado en el teléfono en un objeto Usuario
  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      nombre: json['nombre'] as String,
      correo: json['correo'] as String,
      contrasena: (json['contrasena'] as String?) ?? '',
    );
  }

  // convierte el objeto Usuario en un mapa para poder guardarlo como texto
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'correo': correo,
    };
  }

  /// iniciales para el avatar
  String get iniciales {
    final partes = nombre.trim().split(' ').where((p) => p.isNotEmpty).toList();
    if (partes.isEmpty) return '?';
    if (partes.length == 1) return partes[0][0].toUpperCase();
    return (partes[0][0] + partes[1][0]).toUpperCase();
  }
}
