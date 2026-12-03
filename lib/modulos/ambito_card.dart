import 'package:flutter/material.dart';

class AmbitoCard extends StatelessWidget {
  final String nombre;
  final String subtitulo;
  final IconData icono;
  final Color color;

  const AmbitoCard({
    super.key,
    required this.nombre,
    required this.subtitulo,
    required this.icono,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icono, size: 80, color: color),
          const SizedBox(height: 16),
          Text(
            nombre,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(subtitulo),
        ],
      ),
    );
  }
}
