import 'package:calculadora_eduardo/routes/app_routes.dart';
import 'package:calculadora_eduardo/screens/screens.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Componentes de Fluter'),
        elevation: 30, // Sombra debajo de la barra superior
      ),
      // ListView.separated: renderizado perezoso (lazy). Solo construye lo que cabe en pantalla + separadores
      body: ListView.separated(
        // Construye cada fila dinámicamente según su índice
        itemBuilder: (context, index) => ListTile(
          leading: Icon(AppRoutes.MenuOptions[index].icon), // Icono a la izquierda extraído del modelo de rutas
          title: Text(AppRoutes.MenuOptions[index].name),
          onTap: () {
            // Navegación mediante rutas nombradas definidas en AppRoutes (más limpio que MaterialPageRoute)
            Navigator.pushNamed(context, AppRoutes.MenuOptions[index].route);
          },
        ), 
        separatorBuilder: (context, index) => const Divider(), // Línea divisoria entre elementos
        itemCount: AppRoutes.MenuOptions.length // Cantidad total de elementos a renderizar
      ),
    );
  }
}
