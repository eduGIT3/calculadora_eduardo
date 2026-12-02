
import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedScreen extends StatefulWidget {
  const AnimatedScreen({Key? key}) : super(key: key);

  @override
  State<AnimatedScreen> createState() => _AnimatedScreenState();
}

class _AnimatedScreenState extends State<AnimatedScreen> {

  double _width=50;
  double _height=50;
  Color _color=Colors.blue;
  BorderRadiusGeometry _borderRadious= BorderRadiusGeometry.circular(10);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AnimatedScreen'),
      ),
      body: Center(
        child: Container(
          width: _width,
          height: _height,
          
          decoration: BoxDecoration(
            borderRadius: _borderRadious,
            color: _color,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.play_arrow_outlined, size: 50),
        onPressed: (){
          
          setState(() {
            var altura = Random().nextInt(100)+50; // Value is >= 50 and < 150.
      var anchura = Random().nextInt(100)+50;
      var num1 = Random().nextInt(256);
      var num2 = Random().nextInt(256);
      var num3 = Random().nextInt(256);
      var num4 = Random().nextInt(200) + 56;
      var borderRadius = Random().nextDouble() *(100-0+1)+0;
    
      _width = anchura.toDouble();
      _height = altura.toDouble();
      _color = Color.fromARGB(num4, num2, num3, num1);
      _borderRadious = BorderRadius.circular(borderRadius.toDouble());
          });
        } ),
    );
  }
}


