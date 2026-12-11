# jang_flutter

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

import 'package:flutter/material.dart';

Widget monEcran() {
  return Container(
    color: Colors.orange.shade50,
    child: ListView(
      padding: EdgeInsets.all(20),
      children: [
        // 1. En-tête
        Row(
          children: [
            Icon(Icons.explore, size: 30),
            SizedBox(width: 10),
            Text(
              'TERANGA',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 20),

        // 2. Zone de l'image avec la carte blanche posée dessus
        AspectRatio(
          aspectRatio: 4 / 5,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.blueGrey,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 15,
                  right: 15,
                  bottom: 15,
                  child: Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.wb_sunny_outlined),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text('Une nouvelle façon de vivre votre quotidien.'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 25),

        // 3. Titre et sous-titre
        Text(
          'Les belles choses commencent ici.',
          style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        Text(
          'Des lieux, des rencontres et des idées. Retrouvez ce qui vous ressemble, tout simplement.',
          style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
        ),
        SizedBox(height: 25),

        // 4. Bouton rouge
        Container(
          height: 55,
          decoration: BoxDecoration(
            color: Colors.red.shade700,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.arrow_forward, color: Colors.white),
              SizedBox(width: 10),
              Text(
                'Découvrir Teranga',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10),

        // 5. Lien "J'ai déjà un compte"
        TextButton(
          onPressed: () {},
          child: Text(
            "J'ai déjà un compte",
            style: TextStyle(color: Colors.red.shade700),
          ),
        ),
      ],
    ),
  );
}

SizedBox(height: 20),
AspectRatio(
  aspectRatio: 4 / 5,
  child: Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      image: DecorationImage(
        image: AssetImage('images/image.png'),
        fit: BoxFit.cover,
      ),
    ),
    child: Stack(
      children: [
        Positioned(
          left: 15,
          right: 15,
          bottom: 15,
          child: Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.wb_sunny_outlined),
                SizedBox(width: 12),
                Expanded(
                  child: Text('Lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  ),
),

```dart
import 'package:flutter/material.dart';

class EcranLieu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFFFF8EE),
      child: ListView(
        padding: EdgeInsets.all(15),
        children: [
          // 1. Image avec deux éléments superposés
          AspectRatio(
            aspectRatio: 4 / 3,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                image: DecorationImage(
                  image: AssetImage('images/image.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Icon(Icons.arrow_back, size: 20),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star, size: 16),
                          SizedBox(width: 4),
                          Text('4,8', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),

          // 2. Titre et localisation
          Text(
            'Île de Gorée',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 6),
          Row(
            children: [
              Icon(Icons.location_on, size: 18, color: Colors.grey.shade700),
              SizedBox(width: 6),
              Text('Dakar, Sénégal', style: TextStyle(color: Colors.grey.shade700)),
            ],
          ),
          SizedBox(height: 16),

          // 3. Les trois cases
          Row(
            children: [
              Expanded(child: CaseInfo('2 h', 'Durée')),
              SizedBox(width: 8),
              Expanded(child: CaseInfo('Gratuit', 'Entrée')),
              SizedBox(width: 8),
              Expanded(child: CaseInfo('4,8', 'Note')),
            ],
          ),
          SizedBox(height: 16),

          // 4. Description
          Text(
            "Une île pleine d'histoire, à quelques minutes en bateau de Dakar. Maisons colorées et ruelles calmes.",
            style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
          ),
          SizedBox(height: 20),

          // 5. Prix et bouton
          Row(
            children: [
              Expanded(
                child: Text(
                  '15 000 FCFA',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                width: 150,
                height: 48,
                decoration: BoxDecoration(
                  color: Color(0xFFE5391E),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_forward, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      'Réserver',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),

          // 6. Lien
          TextButton(
            onPressed: () {},
            child: Text(
              'Voir les avis',
              style: TextStyle(color: Color(0xFFE5391E)),
            ),
          ),
        ],
      ),
    );
  }
}

class CaseInfo extends StatelessWidget {
  final String valeur;
  final String titre;

  CaseInfo(this.valeur, this.titre);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        valeur + '\n' + titre,
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
```
