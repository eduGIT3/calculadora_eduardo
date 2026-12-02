import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    Key? key,
    this.hintText,
    this.labelText,
    this.helperText,
    this.suffixIcon,
    this.icon, 
    this.keyboardType, 
    this.obscureText=false,
    required this.formProperties,
    required this.formValues,
  }) : super(key: key);

  final String? hintText;
   final String? labelText;
    final String? helperText;
    final IconData? suffixIcon;
    final IconData? icon;
    final TextInputType? keyboardType;
    final bool obscureText;
    final String formProperties;
     
    final Map<String, String> formValues;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: true,
      //initialValue: 'Introduce Número',
      keyboardType: keyboardType, //Tipo de teclado
      textCapitalization: TextCapitalization.words,
      onChanged:(value) {
        print('value: $value');
        formValues[formProperties]=value;
      },
      validator: (value) {
        if(value!.length<3){
          return 'Mínimo 3 caracteres';
        }
        
      },
      autovalidateMode: AutovalidateMode.onUserInteraction,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        helperText: helperText,
        suffixIcon: Icon(suffixIcon),//Izquierda
        icon: Icon(icon),
        
        border: OutlineInputBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            topRight: Radius.circular(20))
        )
      ),
    );
  }
}
