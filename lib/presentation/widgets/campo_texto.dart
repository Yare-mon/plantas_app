import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// widget
class CampoTexto extends StatelessWidget {
  final String etiqueta;
  final IconData icono;
  final TextEditingController controlador;
  final bool oculto; // true para contraseñas
  final TextInputType teclado;
  final String? Function(String?)? validador;
  final Widget? sufijo;

  const CampoTexto({
    super.key,
    required this.etiqueta,
    required this.icono,
    required this.controlador,
    this.oculto = false,
    this.teclado = TextInputType.text,
    this.validador,
    this.sufijo,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    OutlineInputBorder borde(Color color, double ancho) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: ancho),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          etiqueta,
          style: TextStyle(
              fontSize: 14, fontWeight: FontWeight.bold, color: c.texto),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controlador,
          obscureText: oculto,
          keyboardType: teclado,
          validator: validador,
          style: TextStyle(fontSize: 16, color: c.texto),
          decoration: InputDecoration(
            prefixIcon: Icon(icono, color: c.textoSuave),
            suffixIcon: sufijo,
            filled: true,
            fillColor: c.superficie,
            border: borde(c.borde, 1.5),
            enabledBorder: borde(c.borde, 1.5),
            focusedBorder: borde(c.primario, 2),
            errorBorder: borde(c.error, 1.5),
            focusedErrorBorder: borde(c.error, 2),
            errorStyle: TextStyle(color: c.error),
          ),
        ),
      ],
    );
  }
}
