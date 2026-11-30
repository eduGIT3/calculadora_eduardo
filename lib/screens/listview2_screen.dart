import 'package:flutter/material.dart';

class Listview2Screen extends StatelessWidget {
  final options = const ['Vice City', 'San Andreas', 'GTA V', 'GTA VI'];
  const Listview2Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Listview1 Tipo 2')),
      // Mucho más eficiente en memoria que Listview1 si la lista crece mucho
      body: ListView.separated(
        itemBuilder: (BuildContext context, int index) => ListTile(
          trailing: const Icon(Icons.arrow_forward_ios_outlined),
          title: Text(options[index]),
          onTap: () {
            final version = options[index];
            print(version); // Captura el elemento pulsado usando su índice
          },
        ),
        separatorBuilder: (BuildContext context, int index) => const Divider(), 
        itemCount: options.length,
      ),
    );
  }
}