import 'package:flutter/material.dart';

class CustomCardTipo2 extends StatelessWidget {
  final String imageURL;
  final String? nombre;
  const CustomCardTipo2({super.key, required this.imageURL, this.nombre});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias, //Lo ajusta al Widget par que no salga nada
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25)
      ),
      elevation: 20,
      child: Column(
        children: [
          FadeInImage(
            image: NetworkImage(imageURL),
            placeholder: AssetImage('assets/jar-loading.gif'),
            width: double.infinity,
            height: 325,
            fit: BoxFit.cover,
            fadeInDuration: Duration(milliseconds: 1000), //Tardancia de la difumnación
          ),
          if(nombre!=null)
          Container(
            padding: EdgeInsets.only(top:10,bottom: 10,right: 10),
            alignment: AlignmentDirectional.centerEnd,
            child: Text(nombre ?? 'Raza desconocida') // Valor nombre por defecto
            )
          
        ],
      ),
    );


  }
}