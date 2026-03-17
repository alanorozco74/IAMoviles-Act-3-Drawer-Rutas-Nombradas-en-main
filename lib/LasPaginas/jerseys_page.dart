import 'package:flutter/material.dart';

class JerseysPage extends StatelessWidget {
  const JerseysPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jerseys Oficiales')),
      body: Center(
        child: Image.network('https://raw.githubusercontent.com/alanorozco74/imagenes-/refs/heads/main/chivas%20jerseys.jfif'),
      ),
    );
  }
}