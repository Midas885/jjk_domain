



import 'package:flutter/material.dart';
import 'package:jjk_domain/src/models/personaje_model.dart';
import 'package:jjk_domain/src/widgets/custom_widget.dart';

class PersonajesWidgets {

  Widget personajeItem(BuildContext context, PersonajeModel personaje) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(personaje.perfil),
      ),
      title: Text(
        personaje.nombre,
        style: const TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),
      trailing: const Icon(Icons.arrow_drop_down_outlined, size: 30.0),
      onTap: () {
        _personajeInfoDialog(
          context,
          personaje
        );
      },
    );
  }




  Widget _personajeInfoDialog(BuildContext context, PersonajeModel personaje) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20.0, 
            right: 20.0, 
            top: 8.0,
          bottom: MediaQuery.of(context).viewInsets.bottom + 8.0, 
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            cardTitleWithIcon(personaje.perfil, personaje.nombre),
            const SizedBox(height: 8.0),
            Image.network(personaje.imagen),
            const SizedBox(height: 8.0),
            Text(personaje.descripcion),
            const SizedBox(height: 16.0),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    });
    return SizedBox.shrink();
  }
}