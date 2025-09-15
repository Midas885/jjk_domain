



import 'package:flutter/material.dart';
import 'package:jjk_domain/src/models/momentos_model.dart';
import 'package:jjk_domain/src/widgets/custom_widget.dart';

class MomentosWidgets {
  Widget momentoItem(BuildContext context, MomentosModel momento) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(momento.imagenUrl),
      ),
      title: Text(
        momento.titulo,
        style: const TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),
      trailing: const Icon(Icons.arrow_drop_down_outlined, size: 30.0),
      onTap: () {
        trailerCard(
          context,
          videoUrl: momento.videoUrl,
          profileUrl: momento.imagenUrl,
          title: momento.titulo,
          descripcion: momento.descripcion
        );
      },
    );
  }
}