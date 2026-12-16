import 'package:flutter/material.dart';

import 'catalogue.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma boutique de téléphones')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.phone_android, size: 100),
            const SizedBox(height: 20),
            const Text(
              'Bienvenue dans notre boutique !',
              style: TextStyle(fontSize: 24),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CataloguePage(),
                  ),
                );
              },
              child: const Text('Voir le catalogue'),
            ),
          ],
        ),
      ),
    );
  }
}
