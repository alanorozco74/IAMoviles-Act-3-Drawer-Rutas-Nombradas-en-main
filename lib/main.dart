import 'package:flutter/material.dart';
import 'LasPaginas/jerseys_page.dart';
import 'LasPaginas/tenis_page.dart';
import 'LasPaginas/mochilas_page.dart';
import 'LasPaginas/termos_page.dart';

void main() => runApp(const MiTiendaDeportiva());

class MiTiendaDeportiva extends StatelessWidget {
  const MiTiendaDeportiva({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SportCenter Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      // Definición de Rutas Nombradas
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaPrincipal(),
        '/jerseys': (context) => const JerseysPage(),
        '/tenis': (context) => const TenisPage(),
        '/mochilas': (context) => const MochilasPage(),
        '/termos': (context) => const TermosPage(),
      },
    );
  }
}

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SportCenter Pro')),
      body: const Center(
        child: Text('¡Bienvenido a tu tienda deportiva!', 
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text('wacamaya sports', style: TextStyle(fontWeight: FontWeight.bold)),
              accountEmail: const Text('wacamayasports@sportcenter.com\nAv. Deportiva 123 | Tel: 656 309 0502'),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage('https://raw.githubusercontent.com/alanorozco74/imagenes-/refs/heads/main/wacamaya.jpg'),
              ),
              decoration: const BoxDecoration(color: Colors.blueAccent),
            ),
            ListTile(
              leading: const Icon(Icons.sports_soccer),
              title: const Text('Jerseys'),
              onTap: () => Navigator.pushNamed(context, '/jerseys'),
            ),
            ListTile(
              leading: const Icon(Icons.directions_run),
              title: const Text('Tenis'),
              onTap: () => Navigator.pushNamed(context, '/tenis'),
            ),
            ListTile(
              leading: const Icon(Icons.backpack),
              title: const Text('Mochilas'),
              onTap: () => Navigator.pushNamed(context, '/mochilas'),
            ),
            ListTile(
              leading: const Icon(Icons.local_drink),
              title: const Text('Termos'),
              onTap: () => Navigator.pushNamed(context, '/termos'),
            ),
          ],
        ),
      ),
    );
  }
}