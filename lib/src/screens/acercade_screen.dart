









import 'package:flutter/material.dart';
import 'package:jjk_domain/src/widgets/custom_widget.dart';

class AcercadeScreen extends StatelessWidget {
  const AcercadeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.info_outline),
        title: titleText('Acerca de la Obra'),
        actions: [
          menu(context)
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            textWithTitle(Icons.title, 'Titulo', 'Jujutsu Kaisen'),
            textWithTitle(Icons.history_edu, 'Descripcion', 'Jujutsu Kaisen es un popular manga y anime japonés que ha cautivado a millones de fans en todo el mundo con su oscura temática, batallas dinámicas y personajes carismáticos. La historia sigue a Yuji Itadori, un estudiante de secundaria que se ve envuelto en el peligroso mundo de los hechiceros de Jujutsu y las Maldiciones tras ingerir un objeto maldito.'),
            textWithTitle(Icons.create, 'Creador', 'Gege Akutami es el autor e ilustrador del manga, que comenzó a serializarse en la revista Weekly Shonen Jump de Shueisha en marzo de 2018.'),
            textWithTitle(
              Icons.video_label, 
              'Temporadas del Anime', 
              '''Jujutsu Kaisen (Temporada 1):              
Estreno: Octubre de 2020
Episodios: 24

Arcos cubiertos: 
Arco de Entrenamiento de Introducción, Arco de Batalla de Kyoto, parte del Arco de El Origen de la Obediencia.

Jujutsu Kaisen 0 (Película):
Estreno: Diciembre de 2021 (Japón)
Tipo: Película precuela que adapta la serie de manga de un solo volumen Jujutsu Kaisen 0. Se centra en Yuta Okkotsu y su relación con Rika Orimoto. Es crucial verla para entender mejor el universo.

Jujutsu Kaisen (Temporada 2):
Estreno: Julio de 2023
Episodios: 23

Arcos cubiertos: Arco del Inventario Oculto/Muerte Prematura (Gojo's Past Arc) y el Arco del Incidente de Shibuya.'''
            )
          ],
        ),
      ),
    );
  }
}
