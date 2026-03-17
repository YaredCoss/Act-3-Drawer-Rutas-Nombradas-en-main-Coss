import 'package:flutter/material.dart';
import '../main.dart';

class Mazos extends StatelessWidget {
  const Mazos({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mazos')),
      drawer: const MenuLateral(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Bienvenido a Mazos', style: TextStyle(fontSize: 24, color: Color(0xFF333333), fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Image.network('https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/Captura5.PNG', width: 200, height: 200),
          ],
        ),
      ),
    );
  }
}