


class SerieModel {
  final String title;
  final String fechaTransmision;
  final String sinopsis;
  final String imageUrl;
  final String trailerUrl;
  final List<String> genres;
  final String calificacion;
  final String clasificacionEdad;
  final int totalEpisodios;
  final String duracionEpisodio;

  SerieModel({
    required this.title,
    required this.fechaTransmision,
    required this.sinopsis,
    required this.imageUrl,
    required this.trailerUrl,
    required this.genres,
    required this.calificacion,
    required this.clasificacionEdad,
    required this.totalEpisodios,
    required this.duracionEpisodio,
  });
}
