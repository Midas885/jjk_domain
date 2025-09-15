








import 'package:flutter/material.dart';
import 'package:jjk_domain/src/models/serie_model.dart';
import 'package:jjk_domain/src/widgets/custom_widget.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.home),
        title: titleText('Inicio'),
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
              Image.asset(
                _serieModel.imageUrl,
              ),
              SizedBox(height: 16.0),
              textWithIcon(Icons.title, _serieModel.title),
              textWithTitle(Icons.date_range, 'Transmitido', _serieModel.fechaTransmision),
              textWithTitle(Icons.abc, 'Sinopsis', _serieModel.sinopsis),
              textWithTitle(Icons.star, 'Calificación', _serieModel.calificacion),
              textWithTitle(Icons.category, 'Categoría', _serieModel.clasificacionEdad),
              textWithTitle(Icons.label, 'Clasificación de edad', _serieModel.clasificacionEdad),
              textWithTitle(Icons.category, 'Géneros', _serieModel.genres.join(', ')),
              textWithTitle(Icons.abc, 'Total de Episodios', _serieModel.totalEpisodios.toString()),
              textWithTitle(Icons.watch_later, 'Duración promedio', _serieModel.duracionEpisodio),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        onPressed: () {
          setState(() {
            trailerCard(
              context,
              videoUrl: _serieModel.trailerUrl,
              profileUrl: 'https://i.pinimg.com/736x/dc/c9/e8/dcc9e864d6f71e7746aef6d5b99dc31d.jpg',
              title: 'Trailer de Jujutsu Kaisen Temporada 1',
            );
          });
        },
        //tooltip: 'Acción',
        child: const Icon(Icons.play_arrow),
      ),
    );
  }


  

  final _serieModel = SerieModel(
    title: 'Jujutsu Kaisen',
    fechaTransmision: 'Del 3 de octubre de 2020 al 24 de marzo de 2021',
    sinopsis: 'La historia sigue a Yuji Itadori, un estudiante de secundaria con una fuerza física extraordinaria que, tras un encuentro con un objeto maldito, termina convirtiéndose en el recipiente del poderoso espíritu maligno Ryomen Sukuna. Para proteger a los demás y encontrar una forma de eliminar la maldición, Yuji se une a la Escuela Técnica de Hechicería de Tokio, donde aprende a combatir maldiciones junto a otros hechiceros.',
    imageUrl: 'assets/images/portada1.png',
    trailerUrl: 'https://www.youtube.com/watch?v=pkKu9hLT-t8',
    genres: ['Acción', 'Aventura', 'Fantástico', 'Sobrenatural', 'Horror'],
    calificacion: '8.5/10',
    clasificacionEdad: 'R',
    totalEpisodios: 24,
    duracionEpisodio: '24 minutos por episodio',
  );
}
