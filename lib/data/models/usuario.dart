class Usuario {
  final String nombre;
  final String correo;
  final String contrasena;

  Usuario({
    required this.nombre,
    required this.correo,
    required this.contrasena,
  });

  // cnvierte el map guardado en el telefono en un objeto Usuario
  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      nombre: json['nombre'] as String,
      correo: json['correo'] as String,
      contrasena: json['contrasena'] as String,
    );
  }

  // cnvierte el objetosuario en un mapa para poder guardarlo como texto.
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'correo': correo,
      'contrasena': contrasena,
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
