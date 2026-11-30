import 'package:flutter/material.dart';

class AlertScreen extends StatelessWidget {
  const AlertScreen({Key? key}) : super(key: key);

void displayDialog(BuildContext context){
  showDialog(
    barrierDismissible: true,//Permite cerrarlo
    context: context, 
  builder: (context){
    return AlertDialog( //Mensaje de alerta en pop up
      title: Text('Alerta'),
      content: Text('Contenido del mensaje de alerta'),
    );
  }
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Center(
        child: ElevatedButton(onPressed: (){
          displayDialog(context);
        }, 
        child: Text('Mostrar Alerta',style: TextStyle(fontSize: 20,color: Colors.white),)) ,
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.close),
        onPressed: ()=> Navigator.pop(context)
        ),
    );
  }
}
