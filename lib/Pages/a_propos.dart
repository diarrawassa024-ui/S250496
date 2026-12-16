import 'package:flutter/material.dart';

class AProposPage extends StatelessWidget {
  const AProposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: Icon(Icons.location_on),
              title: Text('Adresse'),
              subtitle: Text('Bamako, Mali'),
            ),
            ListTile(
              leading: Icon(Icons.access_time),
              title: Text('Horaires'),
              subtitle: Text('Lundi au samedi : 8 h – 18 h'),
            ),
            ListTile(
              leading: Icon(Icons.phone),
              title: Text('Téléphone'),
              subtitle: Text('+223 70 00 00 00'),
            ),
          ],
        ),
      ),
    );
  }
}
