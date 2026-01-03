import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

// Premier StatelessWidget : configuration de l'application
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false, // Désactive la bannière de débogage
      home: const pageAccueil(), // Page d'accueil de l'application
    );
  }
}

// Deuxième StatelessWidget : page d'accueil
class pageAccueil extends StatelessWidget {
  const pageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre d'application en haut
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu), // Icône menu
          onPressed: () {}, // Action vide pour l'instant
        ),
        title: const Text('Magazine Infos'),
        centerTitle: true, // Titre centré
        backgroundColor: Colors.blue, // Couleur de fond conforme à la figure
        actions: [
          IconButton(
            icon: const Icon(Icons.search), // Icône recherche
            onPressed: () {}, // Action vide pour l'instant
          ),
        ],
      ),
      // Corps de l'application avec image 
      body: Center(
        child: Image.asset('assets/images/magazinelnfo.jpg'),
      ),
      // Bouton flottant
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Affiche un message dans la console
          print('Tu as cliqué dessus');
        },
        backgroundColor: Colors.blue, // Couleur de fond
        child: const Text('Click'), // Texte sur le bouton
      ),
    );
  }
}