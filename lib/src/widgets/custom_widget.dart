




import 'package:flutter/material.dart';
import 'package:jjk_domain/src/screens/acercade_screen.dart';
import 'package:jjk_domain/src/screens/contratame_screen.dart';
import 'package:jjk_domain/src/screens/enmi_vida_screen.dart';
import 'package:jjk_domain/src/screens/home_screen.dart';
import 'package:jjk_domain/src/screens/momentos_screen.dart';
import 'package:jjk_domain/src/screens/personajes_screen.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

Widget titleText(String text) {
  return Text(
    text,
    style: const TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.bold,
    ),
  );
}

Widget textWithTitle(IconData icon, String title, String text) {
  return ListTile(
    leading: Icon(icon),
    title: Text(
      title,
      style: const TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.bold,
      ),
    ),
    subtitle: Text(
      text,
      style: const TextStyle(
        fontSize: 14.0,
        color: Colors.black87,
      ),
    ),
  );
}

Widget cardTitleWithIcon(String imagenUrl, String title) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(imagenUrl),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
}

Widget trailerCard(BuildContext context, {required String videoUrl, required String profileUrl, required String title, String? descripcion}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        final videoId = YoutubePlayer.convertUrlToId(videoUrl);
        final controller = YoutubePlayerController(
          initialVideoId: videoId!,
          flags: const YoutubePlayerFlags(
            autoPlay: false,
            mute: false,
          ),
        );
        return Padding(
            padding: EdgeInsets.only(
              left: 20.0, 
              right: 20.0, 
              top: 8.0,
              bottom: MediaQuery.of(context).viewInsets.bottom + 16.0, 
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8.0),
                cardTitleWithIcon(profileUrl, title),
                const SizedBox(height: 16.0),
                YoutubePlayer(
                  controller: controller,
                  showVideoProgressIndicator: true,
                ),
                if(descripcion != null)
                  const SizedBox(height: 8.0,),
                if(descripcion != null)
                  Text(descripcion),
                const SizedBox(height: 16.0),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    controller.dispose();
                  },
                  child: const Text('Cerrar'),
                ),
              ],
            ),
          );
      },
    );
    return SizedBox.shrink();
}


Widget textWithIcon(IconData icon, String text) {
  return Row(
    children: [
      const SizedBox(width: 16.0),
      Icon(icon),
      const SizedBox(width: 8.0),
      Text(
        text,
        style: const TextStyle(
          fontSize: 22.0,
          color: Colors.black87,
        ),
      ),
    ],
  );
}

Widget menuItem(IconData icon, String text) {
  return Row(
    children: [
      Icon(icon),
      const SizedBox(width: 8.0),
      Text(text),
    ],
  );
}



Widget menu(BuildContext context) {
  return PopupMenuButton<int>(
    onSelected: (value) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => _navigateTo(value)),
      );
    },
    itemBuilder: (context) {
      return [
        PopupMenuItem(
          value: 1,
          child: menuItem(Icons.home, 'Inicio'),
        ),
        PopupMenuItem(
          value: 2,
          child: menuItem(Icons.person, 'Personajes'),
        ),
        PopupMenuItem(
          value: 3,
          child: menuItem(Icons.video_label, 'Momentos'),
        ),
        PopupMenuItem(
          value: 4,
          child: menuItem(Icons.info, 'Acerca de'),
        ),
        PopupMenuItem(
          value: 5,
          child: menuItem(Icons.monitor_heart_outlined, 'En mi vida'),
        ),
        PopupMenuItem(
          value: 6,
          child: menuItem(Icons.contact_mail_outlined, 'Contrátame'),
        ),
      ];
    },
  );
}

Widget _navigateTo(int value) {
  switch (value) {
    case 1:
      return const HomeScreen();
    case 2:
      return const PersonajesScreen();
    case 3:
      return const MomentosScreen();
    case 4:
      return const AcercadeScreen();
    case 5:
      return const EnmiVidaScreen();
    case 6:
      return const ContratameScreen();
    default:
      return const Text('Opción no válida');
  }
}