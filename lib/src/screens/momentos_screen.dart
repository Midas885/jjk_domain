





import 'package:flutter/material.dart';
import 'package:jjk_domain/src/models/momentos_model.dart';
import 'package:jjk_domain/src/widgets/custom_widget.dart';
import 'package:jjk_domain/src/widgets/momentos_widgets.dart';

class MomentosScreen extends StatefulWidget {
  const MomentosScreen({super.key});

  @override
  createState() => _MomentosScreenState();
}

class _MomentosScreenState extends State<MomentosScreen> {
  final momentosWidgets = MomentosWidgets();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.video_label),
        title: titleText('Mejores Momentos'),
        actions: [
          menu(context),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            
            for ( var momento in momentos)
              momentosWidgets.momentoItem(context, momento),
            SizedBox(height: 16,)
          ],
        ),
      ),
    );
  }


  final List<MomentosModel> momentos = [
    MomentosModel(
    titulo: 'El Dominio de lo Ilimitado: Gojo vs. Sukuna',
    descripcion: 'El primer y explosivo encuentro entre el hechicero más fuerte, Satoru Gojo, y el Rey de las Maldiciones, Ryomen Sukuna, durante la primera temporada. Tras la posesión de Yuji Itadori, Gojo desactiva temporalmente el sello, permitiendo que Sukuna desate su brutal poder. En una exhibición de fuerza sin igual, Sukuna lanza ataques devastadores con una ferocidad sádica. Sin embargo, Gojo responde con una calma desconcertante y una velocidad vertiginosa, utilizando su técnica Ilimitada para dominar por completo a la legendaria maldición.', 
    imagenUrl: 'https://i.pinimg.com/736x/63/a5/dd/63a5dd1cb62f1c1498af52cbf78cc169.jpg', 
    videoUrl: 'https://www.youtube.com/watch?v=0tFr9rSrKZ0'
    ),
    MomentosModel(
    titulo: 'Despertar de un Dominio: Jardín Sombrío de Quimeras', 
    descripcion: 'En un momento de desesperación y empuje al límite, Megumi Fushiguro se ve obligado a desatar su técnica más avanzada: la Expansión de Dominio. En medio de una feroz batalla contra un peligroso Espíritu Maldito, Megumi invoca su Jardín Sombrío de Quimeras, una manifestación incompleta pero poderosa de su innata Técnica de Sombras de Diez Tipos. ', 
    imagenUrl: 'https://i.pinimg.com/736x/1e/f7/ef/1ef7efc0bf1091adef272738e3ccb86d.jpg', 
    videoUrl: 'https://www.youtube.com/watch?v=sBiTLjf9EW8'
    ),
    MomentosModel(
    titulo: 'La Danza de la Amistad: Yuji y Todo vs. Hanami', 
    descripcion: 'Durante el arco del Evento de Intercambio de las Escuelas de Jujutsu, el novato Yuji Itadori y el excéntrico Aoi Todo forjan una conexión instantánea que se traduce en una coreografía de combate brutal contra la poderosa Maldición de Grado Especial, Hanami. La peculiar amistad entre Yuji y Todo, cimentada por su admiración mutua por Jennifer Lawrence y el entrenamiento repentino de "cómo pelear mejor", les permite ejecutar ataques combinados devastadores. Aoi Todo despliega su Boogie Woogie para cambiar posiciones al instante, mientras Yuji usa su Divergent Fist con una precisión letal.', 
    imagenUrl: 'https://i.pinimg.com/736x/7d/be/16/7dbe1625cf67bbdc94a064c99a1f95b8.jpg', 
    videoUrl: 'https://www.youtube.com/watch?v=uNrsMRIOnwQ'
    ),
  ];
}