import 'package:calculadora_eduardo/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CustomCardTipo1 extends StatelessWidget {
  // ⚠️ ¡OJO AQUÍ! El constructor debe llamarse igual que la clase: 'const CustomCardTipo1({super.key});'
  // Poner 'const new({...})' dará un error de compilación porque 'new' es palabra reservada.
  const CustomCardTipo1({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // Card: Contenedor de Material Design con bordes redondeados y sombra por defecto
    return Card(
      child: Column(
        children: [
          ListTile(
            // Usa el color primario centralizado en el tema global de la app (AppTheme)
            leading: Icon(Icons.highlight_alt_outlined, color: AppTheme.primary),
            title: const Text("Aqui va el titulo del card"),
            subtitle: const Text("Voluptate est consequat nisi commodo consectetur tempor consectetur incididunt."),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Row(
              // Alinea los botones al final (derecha) del eje horizontal
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    // Aquí puedes personalizar foregroundColor (color de texto) o backgroundColor
                  ),
                  child: const Text("Ok"),
                ),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.red, // Cambia el fondo del botón
                  ),
                  child: const Text("Cancelar"),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}