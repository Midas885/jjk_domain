



import 'package:flutter/material.dart';
import 'package:jjk_domain/src/widgets/custom_widget.dart';

class ContratameScreen extends StatelessWidget {
  const ContratameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.contact_mail_outlined),
        title: titleText('Contratame'),
        actions: [
          menu(context)
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundImage: AssetImage('assets/images/watashi.jpg'),
                radius: 100,
              ),
              SizedBox(height: 10,),
              titleText('Datos Personales'),
              textWithTitle(Icons.abc, 'Nombre', 'Carlos'),
              textWithTitle(Icons.abc_sharp, 'Apellidos', 'Perez Divair'),
              textWithTitle(Icons.numbers, 'Matricula', '2023-1200'),
              textWithTitle(Icons.phone_callback, 'Telefono', '(809) 789-6182'),
              textWithTitle(Icons.email, 'Correo', '20231200@itla.edu.do'),
              textWithTitle(Icons.school, 'Carrera', 'Desarrollo de Software')
            ],
          )
        ),
      ),
    );
  }
}
