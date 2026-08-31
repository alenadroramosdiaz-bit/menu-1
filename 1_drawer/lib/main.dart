import 'package:flutter/material.dart';

// ============================================================
// GUÍA DE APRENDIZAJE N.1 - MENÚS EN FLUTTER
// Menú 1: Drawer (menú lateral deslizable)
//
// Características:
// - Se abre normalmente desde el ícono ☰
// - Widget principal: Drawer
// - Muy usado en aplicaciones móviles con varias secciones
// ============================================================

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejemplo Drawer',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _seccionActual = 'Inicio';

  void _seleccionarSeccion(String seccion) {
    setState(() => _seccionActual = seccion);
    Navigator.pop(context); // cierra el Drawer al seleccionar
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_seccionActual),
      ),
      // El widget Drawer se declara directamente en el Scaffold.
      // Flutter agrega automáticamente el ícono ☰ en el AppBar.
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('Aprendiz SENA'),
              accountEmail: Text('analisis.desarrollo@sena.edu.co'),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.school, size: 40, color: Colors.indigo),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inicio'),
              selected: _seccionActual == 'Inicio',
              onTap: () => _seleccionarSeccion('Inicio'),
            ),
            ListTile(
              leading: const Icon(Icons.map),
              title: const Text('TurisGo'),
              selected: _seccionActual == 'TurisGo',
              onTap: () => _seleccionarSeccion('TurisGo'),
            ),
            ListTile(
              leading: const Icon(Icons.book),
              title: const Text('Algoritmos'),
              selected: _seccionActual == 'Algoritmos',
              onTap: () => _seleccionarSeccion('Algoritmos'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configuración'),
              selected: _seccionActual == 'Configuración',
              onTap: () => _seleccionarSeccion('Configuración'),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Salir'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.menu_open, size: 80, color: Colors.indigo),
            const SizedBox(height: 16),
            Text(
              'Sección actual: $_seccionActual',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text('Desliza desde el borde izquierdo\no toca el ícono ☰ para abrir el menú'),
          ],
        ),
      ),
    );
  }
}
