import 'package:calculadora_eduardo/theme/app_theme.dart';
import 'package:flutter/material.dart';
import '../widgets/widgets.dart'; // Importación desde el archivo de barril de widgets

class CardScreen extends StatelessWidget {
  const CardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tarjetas (cards)'),
      ),
      // ListView estándar: renderiza todos los hijos de golpe (ideal si son pocos elementos fijos)
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          const CustomCardTipo1(), // Widget personalizado reutilizable sin parámetros
          const SizedBox(height: 20), // Separador invisible para dar aire vertical entre tarjetas
          // Widgets personalizados reutilizables recibiendo argumentos por constructor
          const CustomCardTipo2(
            nombre: 'Bulldog',
            imageURL: 'https://ichef.bbci.co.uk/ace/ws/800/cpsprodpb/15665/production/_107435678_perro1.jpg.webp'
          ),
          const SizedBox(height: 20),
          const CustomCardTipo2(
            nombre: 'Mestizo',
            imageURL: 'https://content.nationalgeographic.com.es/medio/2022/12/12/perro-1_514aad3b_221212161023_1280x720.jpg',
          ),  
          const SizedBox(height: 20),
          const CustomCardTipo2(
            nombre: 'Pitbull',
            imageURL: 'https://content.nationalgeographic.com.es/medio/2026/10/02/perro-pitbull_00000000_261002131947_512x288.webp',
          ),  
          const SizedBox(height: 20),
          const CustomCardTipo2(
            nombre: 'Bloodhound',
            imageURL: 'https://cdn.hometogo.net/assets/wl-blog/f486adbcf3bcdd9145a966c8830d96b1_Bloodhound.jpg',
          ),  
          const SizedBox(height: 20),
          const CustomCardTipo2(
            nombre: 'Galgo',
            imageURL: 'https://eoc.cat/wp-content/uploads/2024/11/r-perros-espana-1080x675.jpg',
          ),
        ], 
      )
    );
  }
}

