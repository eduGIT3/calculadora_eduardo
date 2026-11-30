import 'package:flutter/material.dart';

class CustomCardTipo2 extends StatelessWidget {
  // Propiedades inmutables (final) obligatorias en un StatelessWidget
  final String imageURL; // Obligatoria (required en el constructor)
  final String? nombre;  // Opcional (puede ser null, por eso lleva '?')

  const CustomCardTipo2({super.key, required this.imageURL, this.nombre});

  @override
  Widget build(BuildContext context) {
    return Card(
      // Recorta cualquier hijo (como la imagen) que sobresalga de los bordes redondeados de la Card
      clipBehavior: Clip.antiAlias,
      // Define la forma y el radio de las esquinas de la tarjeta
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      elevation: 20, // Intensidad de la sombra proyectada
      child: Column(
        children: [
          // Muestra un GIF local mientras descarga la imagen de internet y hace una transición suave
          FadeInImage(
            image: NetworkImage(imageURL),
            placeholder: const AssetImage('assets/jar-loading.gif'), // Debe estar declarado en pubspec.yaml
            width: double.infinity, // Ocupa todo el ancho disponible de la tarjeta
            height: 325,
            fit: BoxFit.cover, // Escala la imagen para cubrir todo el espacio sin deformarse (recortando si hace falta)
            fadeInDuration: const Duration(milliseconds: 1000), // Duración de la animación de aparición (1 seg)
          ),
          // Renderizado condicional: solo construye el Container si 'nombre' no es nulo
          if (nombre != null)
            Container(
              padding: const EdgeInsets.only(top: 10, bottom: 10, right: 10),
              alignment: AlignmentDirectional.centerEnd, // Alinea el texto a la derecha
              // Operador Null-Coalescing (??): si 'nombre' fuera null, mostraría 'Raza desconocida'
              child: Text(nombre ?? 'Raza desconocida'),
            )
        ],
      ),
    );
  }
}