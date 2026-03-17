import 'package:flutter/material.dart';

class MochilasPage extends StatelessWidget {
  const MochilasPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mochilas Deportivas')),
      body: Center(
        child: Image.network('https://raw.githubusercontent.com/alanorozco74/imagenes-/refs/heads/main/MOCHILA_CHIVAS.webp'),
      ),
    );
  }
}