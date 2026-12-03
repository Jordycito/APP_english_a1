import 'package:flutter/material.dart';
import '../modulos/ambito_card.dart';

class Parcial2Page extends StatelessWidget {
  const Parcial2Page({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: color,
          foregroundColor: Colors.white,
          title: const Text('Parcial 2'),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: 'Speaking'),
              Tab(text: 'Reading'),
              Tab(text: 'Listening'),
              Tab(text: 'Grammar'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            AmbitoCard(
              nombre: 'Speaking - Parcial 2',
              subtitulo: 'Aquí irá el contenido de este ámbito.',
              icono: Icons.mic,
              color: color,
            ),
            AmbitoCard(
              nombre: 'Reading - Parcial 2',
              subtitulo: 'Aquí irá el contenido de este ámbito.',
              icono: Icons.menu_book,
              color: color,
            ),
            AmbitoCard(
              nombre: 'Listening - Parcial 2',
              subtitulo: 'Aquí irá el contenido de este ámbito.',
              icono: Icons.headphones,
              color: color,
            ),
            AmbitoCard(
              nombre: 'Grammar - Parcial 2',
              subtitulo: 'Aquí irá el contenido de este ámbito.',
              icono: Icons.edit_note,
              color: color,
            ),
          ],
        ),
      ),
    );
  }
}
