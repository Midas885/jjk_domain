



import 'package:flutter/material.dart';
import 'package:jjk_domain/src/models/personaje_model.dart';
import 'package:jjk_domain/src/widgets/custom_widget.dart';
import 'package:jjk_domain/src/widgets/personajes_widgets.dart';

class PersonajesScreen extends StatefulWidget {
  const PersonajesScreen({super.key});

  @override
  createState() => _PersonajesScreenState();
}

class _PersonajesScreenState extends State<PersonajesScreen> {
  final personajesWidgets = PersonajesWidgets();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.person),
        title: Text('Personajes'),
        actions: [
          menu(context),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var personaje in personajes)
                personajesWidgets.personajeItem(context, personaje),
              SizedBox(height: 16.0),
            ],
          ),
        ),
      ),
    );
  }


  final List<PersonajeModel> personajes = [
    PersonajeModel(
      nombre: 'Yuji Itadori',
      perfil: 'https://i.pinimg.com/736x/e8/4c/c1/e84cc13c7f7f445ac2df34e3a63f0204.jpg',
      imagen: 'https://static1.srcdn.com/wordpress/wp-content/uploads/2024/08/custom-image-of-sukuna-and-yuji-itadori.jpg',
      descripcion: 'Yuji Itadori es el protagonista de la serie, un estudiante de secundaria con una fuerza física excepcional. Su vida da un giro radical cuando consume un dedo maldito del temible Ryomen Sukuna para salvar a sus amigos. Ahora, comparte su cuerpo con la entidad maldita y se une a la Escuela de Hechicería de Tokio para recolectar los demás dedos de Sukuna y así poder ser ejecutado cuando contenga todo su poder, sirviendo como un recipiente para eliminar la amenaza. Yuji es un personaje de buen corazón, empático y leal, con un fuerte sentido de la justicia y una sorprendente resistencia al control de Sukuna. A pesar de la oscuridad que lo rodea, mantiene una actitud optimista y una determinación inquebrantable para salvar a otros.',
    ),
    PersonajeModel(
      nombre: 'Megumi Fushiguro',
      perfil: 'https://i.pinimg.com/736x/40/66/59/406659ed7e54ce3f85e8f293c47204e9.jpg',
      imagen: 'https://i.pinimg.com/736x/72/d1/51/72d1518d0b238db095925f9af659ae87.jpg',
      descripcion: 'Megumi Fushiguro es uno de los compañeros de primer año de Yuji en la Escuela de Hechicería de Tokio y un hechicero de Jujutsu con un talento innato. Es descendiente del prestigioso Clan Zenin y posee una técnica maldita única: la Técnica de Sombras de Diez Tipos, que le permite invocar y controlar Shikigamis (espíritus familiares) utilizando las sombras. Megumi es un personaje tranquilo, reservado y pragmático, que a menudo oculta sus verdaderas emociones. A diferencia de Yuji, tiene una visión más fría del mundo de los hechiceros y está dispuesto a sacrificar a unos pocos para salvar a muchos, aunque su moralidad se ve desafiada y evoluciona a lo largo de la serie, especialmente por la influencia de Yuji.',
    ),
    PersonajeModel(
      nombre: 'Nobara Kugisaki',
      perfil: 'https://i.pinimg.com/736x/1a/15/e8/1a15e80e90faa4ec7f26c66d75af4ab7.jpg',
      imagen: 'https://static1.srcdn.com/wordpress/wp-content/uploads/2025/02/nobara-about-to-hairpin-kechizu.jpg',
      descripcion: 'Nobara Kugisaki es la tercera integrante del trío de primer año, una hechicera de Jujutsu originaria de un pueblo rural que valora su individualidad y su feminidad. Utiliza una Técnica de Manipulación de Muñecos de Paja que le permite infundir su energía maldita en sus martillos y clavos, y usarlos para dañar a sus oponentes a distancia o incluso a través de un muñeco vudú. Nobara es audaz, ruidosa y con una personalidad fuerte que no se deja intimidar por nada ni por nadie. Es ferozmente leal a sus amigos y tiene una gran confianza en sí misma, lo que la convierte en una hechicera formidable y un alivio cómico necesario en los momentos más oscuros de la serie.',
    ),
    PersonajeModel(
      nombre: 'Satoru Gojo',
      perfil: 'https://static1.srcdn.com/wordpress/wp-content/uploads/2023/10/gojo-satoru-from-jujutsu-kaisen-1.jpg',
      imagen: 'https://static1.srcdn.com/wordpress/wp-content/uploads/2023/10/gojo-satoru-from-jujutsu-kaisen-2.jpg',
      descripcion: 'Satoru Gojo es el hechicero de Jujutsu más fuerte del mundo y el maestro del trío de primer año. Posee dos habilidades hereditarias y extremadamente raras: los Seis Ojos y la técnica Ilimitada (Limitless). Los Seis Ojos le otorgan una percepción visual y de energía maldita sin igual, mientras que Ilimitada le permite manipular el espacio a nivel atómico, creando defensa y ataque absolutos. Satoru es un personaje carismático, confiado, a menudo jovial y despreocupado, pero también increíblemente inteligente y despiadado cuando la situación lo requiere. Su objetivo es reformar el mundo Jujutsu desde dentro, criando a la próxima generación de hechiceros fuertes para que lo reemplacen.',
    ),
    PersonajeModel(
      nombre: 'Ryomen Sukuna',
      perfil: 'https://i.pinimg.com/736x/30/b9/67/30b967b7f06d4757516f7df3e521450f.jpg',
      imagen: 'https://i.pinimg.com/736x/8e/6e/ca/8e6ecab84d9012903ab03b623f096ed6.jpg',
      descripcion: 'Ryomen Sukuna es el "Rey de las Maldiciones", una entidad extremadamente poderosa y malvada que existió hace mil años y fue sellado en veinte dedos. Ahora reside dentro del cuerpo de Yuji Itadori. Es un ser sádico, arrogante y egocéntrico, que no se preocupa por la vida humana y solo busca su propio placer y destrucción. Sus habilidades malditas son inmensas, con técnicas de corte y control del fuego devastadoras. A pesar de su naturaleza maligna, es una pieza clave en la trama, a menudo observando el desarrollo de Yuji y los demás hechiceros con un interés cruel, esperando el momento oportuno para recuperar su poder completo y sembrar el caos.',
    ),
  ];
}