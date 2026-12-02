import 'package:calculadora_eduardo/theme/app_theme.dart';
import 'package:flutter/material.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({Key? key}) : super(key: key);

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  double _sliderValue=100;
  bool _sliderEnable=true;
  bool light=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SliderScreen'),
      ),
      body: Column(
        children: [
          Slider.adaptive(
            activeColor: AppTheme.primary,
            min: 50,
            max: 400,
            value: _sliderValue,
             
            onChanged:_sliderEnable ? (value) {
              _sliderValue=value;
              print(value);
             
              setState(() {
                
              });
            }:null //Desativa slider si el ckeckBox no esta activo
            ),
         
            Text('$_sliderValue'),
            Checkbox(
              value: _sliderEnable, 
              onChanged: (value){
                _sliderEnable=value??true;
                setState(() {
                  
                });
              }
              ),

              Switch(
                value: _sliderEnable, 
                activeThumbColor: Colors.red,
                onChanged:(value) {
                  setState(() {
                    _sliderEnable=value;
                  });
                }, 
                )
        ],
      )
    );
  }
}
