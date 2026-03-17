import 'package:flutter/material.dart';
import '../main.dart';

class Tarjetas extends StatelessWidget {
  const Tarjetas({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tarjetas')),
      drawer: const MenuLateral(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Bienvenido a Tarjetas', style: TextStyle(fontSize: 24, color: Color(0xFF333333), fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Image.network('https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/Captura6.PNG', width: 200, height: 200),
          ],
        ),
      ),
    );
  }
}