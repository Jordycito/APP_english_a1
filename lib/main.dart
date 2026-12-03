import 'package:flutter/material.dart';
import 'parciales/parcial1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aprendiendo Ingles',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Aprendiendo Ingles'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Colores pastel
  static const Color rojoPastel  = Color(0xFFF28B82);
  static const Color verdePastel = Color(0xFF81C995);
  static const Color azulPastel  = Color(0xFF8AB4F8);

  void _irAParcial(BuildContext context, int numero, Color color) {
    final Widget destino = numero == 1
        ? Parcial1Page(color: color)
        : ParcialPage(numeroParcial: numero, color: color);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => destino),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      // ===== MENÚ LATERAL (sin cambios, solo colores pastel) =====
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Módulos de Inglés',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.looks_one),
              title: const Text('Parcial 1'),
              onTap: () {
                Navigator.pop(context);
                _irAParcial(context, 1, rojoPastel);
              },
            ),
            ListTile(
              leading: const Icon(Icons.looks_two),
              title: const Text('Parcial 2'),
              onTap: () {
                Navigator.pop(context);
                _irAParcial(context, 2, verdePastel);
              },
            ),
            ListTile(
              leading: const Icon(Icons.looks_3),
              title: const Text('Parcial 3'),
              onTap: () {
                Navigator.pop(context);
                _irAParcial(context, 3, azulPastel);
              },
            ),
          ],
        ),
      ),

      // ===== CUERPO: 3 RECUADROS PEQUEÑOS Y CENTRADOS =====
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            // Ancho máximo de cada celda: en web se ven chiquitas
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 180, // ajusta este valor a tu gusto
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1, // 1 = cuadrado perfecto
            ),
            children: [
              _moduloCuadrado(
                context,
                titulo: 'Parcial 1',
                color: rojoPastel,
                numero: 1,
              ),
              _moduloCuadrado(
                context,
                titulo: 'Parcial 2',
                color: verdePastel,
                numero: 2,
              ),
              _moduloCuadrado(
                context,
                titulo: 'Parcial 3',
                color: azulPastel,
                numero: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Recuadro cuadrado más pequeño
  Widget _moduloCuadrado(
    BuildContext context, {
    required String titulo,
    required Color color,
    required int numero,
  }) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(20),
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _irAParcial(context, numero, color),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.school, color: Colors.white, size: 32),
              const SizedBox(height: 6),
              Text(
                titulo,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== PANTALLA GENÉRICA PARA PARCIALES PENDIENTES DE SEPARAR =====
class ParcialPage extends StatelessWidget {
  const ParcialPage({
    super.key,
    required this.numeroParcial,
    required this.color,
  });

  final int numeroParcial;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: color,
          foregroundColor: Colors.white,
          title: Text('Parcial $numeroParcial'),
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
            _contenidoAmbito('Speaking', Icons.mic, color),
            _contenidoAmbito('Reading', Icons.menu_book, color),
            _contenidoAmbito('Listening', Icons.headphones, color),
            _contenidoAmbito('Grammar', Icons.edit_note, color),
          ],
        ),
      ),
    );
  }

  // Contenido placeholder de cada ámbito
  Widget _contenidoAmbito(String nombre, IconData icono, Color color) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icono, size: 80, color: color),
          const SizedBox(height: 16),
          Text(
            '$nombre - Parcial $numeroParcial',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Aquí irá el contenido de este ámbito.'),
        ],
      ),
    );
  }
}
