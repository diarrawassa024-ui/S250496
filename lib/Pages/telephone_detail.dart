import 'package:flutter/material.dart';

class TelephoneDetail extends StatelessWidget {
  final Map<String, String> telephone;

  const TelephoneDetail({super.key, required this.telephone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(telephone['nom']!),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                telephone['image']!,
                height: 240,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.phone_android, size: 150),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              telephone['nom']!,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text('Marque : ${telephone['marque']}'),
            Text('Prix : ${telephone['prix']}'),
            Text('Mémoire : ${telephone['memoire']}'),
            const SizedBox(height: 16),
            Text(
              telephone['description']!,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
