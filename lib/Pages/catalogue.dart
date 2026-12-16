import 'package:flutter/material.dart';

import 'telephone_detail.dart';
import 'a_propos.dart';

class CataloguePage extends StatelessWidget {
  const CataloguePage({super.key});

  static const telephones = [
    {
      'nom': 'iPhone 15',
      'marque': 'Apple',
      'prix': '850 000 FCFA',
      'memoire': '128 Go',
      'description':
          'Smartphone Apple avec écran OLED et appareil photo avancé.',
      'image': ' images/image.jpg',
    },
    {
      'nom': 'Samsung Galaxy S24',
      'marque': 'Samsung',
      'prix': '780 000 FCFA',
      'memoire': '256 Go',
      'description': 'Smartphone Samsung puissant avec écran AMOLED.',
      'image': 'images/image1.jpg',
    },
    {
      'nom': 'Redmi Note 13',
      'marque': 'Xiaomi',
      'prix': '180 000 FCFA',
      'memoire': '128 Go',
      'description': 'Un téléphone polyvalent avec un grand écran.',
      'image': 'images/image2.jpg',
    },
    {
      'nom': 'Tecno Camon 30',
      'marque': 'Tecno',
      'prix': '220 000 FCFA',
      'memoire': '256 Go',
      'description': 'Téléphone conçu pour la photo et le divertissement.',
      'image': 'images/image3.jpg',
    },
    {
      'nom': 'Infinix Note 40',
      'marque': 'Infinix',
      'prix': '200 000 FCFA',
      'memoire': '256 Go',
      'description': 'Smartphone avec grande autonomie et recharge rapide.',
      'image': 'images/image4.jpg',
    },
    {
      'nom': 'Nokia G42',
      'marque': 'Nokia',
      'prix': '160 000 FCFA',
      'memoire': '128 Go',
      'description': 'Téléphone fiable pour une utilisation quotidienne.',
      'image': 'images/image5.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalogue des téléphones'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'À propos',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AProposPage()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: telephones.length,
        itemBuilder: (context, index) {
          final telephone = telephones[index];

          return Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Image.asset(
                telephone['image']!,
                width: 60,
                height: 70,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.phone_android, size: 50),
              ),
              title: Text(
                telephone['nom']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(telephone['prix']!),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TelephoneDetail(telephone: telephone),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
