import 'package:flutter/material.dart';

class TenisPage extends StatelessWidget {
  const TenisPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tenis de Alto Rendimiento')),
      body: Center(
        child: Image.network('https://raw.githubusercontent.com/alanorozco74/imagenes-/refs/heads/main/f50%20naranajs%20111111.jpg'),
      ),
    );
  }
}