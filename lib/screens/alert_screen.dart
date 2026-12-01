import 'package:flutter/material.dart';

class AlertScreen extends StatelessWidget {
  const AlertScreen({Key? key}) : super(key: key);

  // Método que recibe el BuildContext para poder dibujar el diálogo sobre la pantalla actual
  void displayDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false, // Si es true, permite cerrar la alerta tocando fuera de ella
      context: context, 
      builder: (context) {
        return AlertDialog( // Widget nativo estilo Material Design para ventanas emergentes
          title: const Text('Alerta'),
          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Contenido del mensaje de alerta'),
              SizedBox(height: 20,),
              FlutterLogo(size: 100,)
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), 
              child: Text('Cancelar'))
          ],
          // Ojo: aquí faltaría la propiedad 'actions: []' para botones de Aceptar/Cancelar
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            displayDialog(context); // Llama al método pasando el contexto del árbol de widgets
          }, 
          child: const Text('Mostrar Alerta', style: TextStyle(fontSize: 20, color: Colors.white)),
        ),
      ),
      // Botón flotante en la esquina inferior derecha
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.close),
        onPressed: () => Navigator.pop(context), // Destruye la pantalla actual y vuelve a la anterior en la pila
      ),
    );
  }
}