import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

/// Widget 8: Renglón con palomita para listas de consejos.
class ItemLista extends StatelessWidget {
  final String texto;

  const ItemLista({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle_outline, size: 20, color: c.primario),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              texto,
              style: TextStyle(fontSize: 15, height: 1.4, color: c.texto),
            ),
          ),
        ],
      ),
    );
  }
}