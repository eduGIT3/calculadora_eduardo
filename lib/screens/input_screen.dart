import 'package:flutter/material.dart';

import '../widgets/widgets.dart';

class InputScreen extends StatelessWidget {
  const InputScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final myFormKey=GlobalKey<FormState>();

    final Map<String, String> formValues={
      "nombre":"Jason",
      "apellido":"Duval",
      "email":"jason@gta.com",
      "password":'ilovelucia',
      "role":"usuario"
    };

    return Scaffold(
      appBar: AppBar(
        title: Text('InputScreen'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),

        child: Form(
          key: myFormKey,
          child: Column(
            children: [
              CustomTextFormField(
                hintText: 'Nombre',
              labelText: 'Nombre Usuario',
              helperText: 'helperText',
              suffixIcon: Icons.person_outlined,//Izquierda
              icon: Icons.person_2_outlined, formProperties: 'nombre', formValues: formValues,
              
              ),
              SizedBox(height: 20,),
              CustomTextFormField(
              hintText: 'Apellidos',
              labelText: 'Apellidos Usuario',
              
              suffixIcon: Icons.person_outlined,//Izquierda
              icon: Icons.person_4_outlined,
              formProperties: 'apellido', formValues: formValues,
              
              ),
              
              SizedBox(height: 20,),
               CustomTextFormField(
                hintText: 'Correo',
              labelText: 'Correo Usuario',
              
              suffixIcon: Icons.email_outlined,//Izquierda
              icon: Icons.mark_email_read_outlined,
              keyboardType: TextInputType.emailAddress,
              formProperties: 'email', formValues: formValues,
              
              
              ),
              SizedBox(height: 20,),
               CustomTextFormField(
                hintText: 'Contraseña',
              labelText: 'Contraseña usuario',
              formProperties: 'password', formValues: formValues,
              
              suffixIcon: Icons.lock_clock,//Izquierda
              icon: Icons.lock,
              keyboardType: TextInputType.phone,
              obscureText: true,
              ),
              SizedBox(height: 25),
              DropdownButtonFormField(
                initialValue: 'usuario',
                items: [
                  DropdownMenuItem(child: Text('Usuario'), value: 'usuario'),
                  DropdownMenuItem(child: Text('Admin'), value: 'admin'),
                   DropdownMenuItem(child: Text('Programador'), value: 'programador'),
                    DropdownMenuItem(child: Text('Editor'), value: 'editor'),
                ],
                 onChanged:(value) {
                  print(value);
                  formValues['role'] = value ?? 'usuario'; //Valor por defecto
                 },
                 ),

              SizedBox(height: 50,),
              ElevatedButton(
                onPressed: (){
                  FocusScope.of(context).requestFocus(FocusNode()); //Quitamos teclado al pulsar boton
                  if(!myFormKey.currentState!.validate()){
                    print('Formulario no valido');
                    return;
                  }
                    print(formValues);
              }, 
              child: SizedBox(
                child: Center(child: Text('Enviar')),
                 width: double.infinity, ),
              
              )
            ],
          ),
        ),
      ),
    );
  }
}

