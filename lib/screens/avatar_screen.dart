import 'package:flutter/material.dart';

class AvatarScreen extends StatelessWidget {
  const AvatarScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AvatarScreen'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              child: Text('EC'),
            ),
          )
        ],
      ),
      
      body: Center(
        child: CircleAvatar(
          maxRadius: 150,
          backgroundImage: NetworkImage('https://i.3djuegos.com/juegos/16751/grand_theft_auto_vi/fotos/ficha/grand_theft_auto_vi-5959273.webp'),
          
        ),
      ),
    );
  }
}
