import 'package:flutter/material.dart';
import 'package:myapp/LasPaginas/pantalla_inicio.dart';
import 'package:myapp/LasPaginas/pantalla_progreso.dart';
import 'package:myapp/LasPaginas/pantalla_categorias.dart';
import 'package:myapp/LasPaginas/pantalla_mazos.dart';
import 'package:myapp/LasPaginas/pantalla_tarjetas.dart';

void main() => runApp(const FlashcardsApp());

class FlashcardsApp extends StatelessWidget {
  const FlashcardsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcards Estudio',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFBF8F1), // Fondo Crema
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF333333), // Gris Oscuro
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Inicio(),
        '/progreso': (context) => const Progreso(),
        '/categorias': (context) => const Categorias(),
        '/mazos': (context) => const Mazos(),
        '/tarjetas': (context) => const Tarjetas(),
      },
    );
  }
}

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFFFBF8F1),
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF333333)),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/Captura3.PNG',
                ),
              ),
              accountName: Text(
                'Flashcards Estudio',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              accountEmail: Text('flashcards@gmail.com'),
            ),

            // INFORMACIÓN SEPARADA (ANTES estaba todo junto)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  SizedBox(height: 5),
                  Text("📍 Calle Lomas Carás 55602"),
                  SizedBox(height: 5),
                  Text("📞 6562722740"),
                  SizedBox(height: 10),
                ],
              ),
            ),

            const Divider(),

            // LISTA CON EXPANDED (para evitar overflow)
            Expanded(
              child: ListView(
                children: [
                  _crearItem(context, Icons.home_filled, 'Inicio', '/'),
                  _crearItem(context, Icons.trending_up, 'Progreso', '/progreso'),
                  _crearItem(context, Icons.style, 'Categorías', '/categorias'),
                  _crearItem(context, Icons.view_carousel, 'Mazos', '/mazos'),
                  _crearItem(context, Icons.sim_card, 'Tarjetas', '/tarjetas'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _crearItem(BuildContext context, IconData icono, String texto, String ruta) {
    return ListTile(
      leading: Icon(icono, color: const Color(0xFF333333)),
      title: Text(
        texto,
        style: const TextStyle(color: Color(0xFF333333)),
      ),
      onTap: () => Navigator.pushReplacementNamed(context, ruta),
    );
  }
}