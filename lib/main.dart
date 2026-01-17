import 'package:flutter/material.dart';
import 'redacteurs.dart';

void main() {
  runApp(const MonAppli());
}

// 1. Widget principal de l'application
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      home: const pageAccueil(),
    );
  }
}

// 2. Widget pour la page d'accueil
class pageAccueil extends StatelessWidget {
  const pageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        // leading: IconButton(
        //   icon: const Icon(Icons.menu),
        //   onPressed: () {
        //     //   aCtion pour le menu
        //     ScaffoldMessenger.of(context).showSnackBar(
        //       const SnackBar(content: Text('Menu clique')),
        //     );
        //   },
        // ),
        
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.pink[400],
        foregroundColor: Colors.white,
        actions: [
        IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
               // Action pour la recherche
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Recherche cliquée !')),
              );
            },
          ),
        ],
      ),

    //  Icon dynamique avec Drawer

    // drawer: Drawer(
    //   child: ListView(
    //     padding: EdgeInsets.zero,
    //     children: [
    //       // en tete du drawer
    //       DrawerHeader(
    //         decoration: BoxDecoration(
    //           color: Colors.pink[400],
    //         ),
    //         child: const Text(
    //           'Menu Magazine Infos',
    //           style: TextStyle(
    //             color: Colors.white,
    //             fontSize: 24,
    //           ),
    //         ),
    //       ),

    //       // Ajout de listes des options

    //       ListTile(
    //         leading: const Icon(Icons.home),
    //         title: const Text('Acceuil'),
    //         onTap: () {
    //           Navigator.pop(context); // pour fermer le drawer

    //         },
    //       ),


    //       ListTile(
    //         leading: const Icon(Icons.settings),
    //         title: const Text('Parametres'),
    //         onTap: () {
    //           Navigator.pop(context);
    //           // ajout de navigation
    //         },
    //       )
    //     ],
    //   )
    // ),




    // Dans le Scaffold de pageAccueil, ajoutez la propriété drawer:
  drawer: Drawer(
    child: ListView(
      children: [
        const DrawerHeader(
          decoration: BoxDecoration(
            color: Colors.blue,
          ),
          child: Text(
            'Magazine Infos',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.home),
          title: const Text('Accueil'),
          onTap: () {
            Navigator.pop(context); // Ferme le drawer
            // Nous sommes déjà sur la page d'accueil
          },
        ),
        ListTile(
          leading: const Icon(Icons.people),
          title: const Text('Gestion des rédacteurs'),
          onTap: () {
            Navigator.pop(context); // Ferme le drawer
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RedacteurInterface()),
            );
          },
        ),
      ],
    ),
  ),


      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image bannière
            Image.asset(
              'assets/images/magazineInfo2.jpg',
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),
            // Widgets personnalisés
            const PartieTitre(),
            const PartieTexte(),
            const PartieIcone(),
            const PartieRubrique(),
          ],
        ),
      ),
      
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     print('Tu as cliqué dessus');
      //   },
      //   backgroundColor: Colors.blue,
      //   child: const Text('Click'),
      // ),


    );
  }
}

// 3. Widget pour la partie titre
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bienvenue au Magazine Infos',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blue[800],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Votre magazine numérique, votre source d\'inspiration',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}

// 4. Widget pour la partie texte descriptive
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: const Text(
        'Magazine Infos est bien plus qu\'un simple magazine d\'information. '
        'C\'est votre fenêtre vers le monde, une source inestimable de connaissances '
        'et d\'actualités soigneusement sélectionnées pour vous éclairer sur les enjeux '
        'mondiaux, la culture, la science, et même le divertissement.',
        style: TextStyle(
          fontSize: 14,
          color: Colors.black87,
          height: 1.5,
        ),
        textAlign: TextAlign.justify,
      ),
    );
  }
}

// 5. Widget pour la partie icônes (TEL, MAIL, PARTAGE)
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Icône Téléphone
          Container(
            child: Column(
              children: [
                Icon(Icons.phone, color: Colors.pink[400], size: 30),
                const SizedBox(height: 5),
                Text(
                  'TEL',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink[400],
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
          // Icône Mail
          Container(
            child: Column(
              children: [
                Icon(Icons.mail, color: Colors.pink[400], size: 30),
                const SizedBox(height: 5),
                Text(
                  'MAIL',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink[400],
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
          // Icône Partage
          Container(
            child: Column(
              children: [
                Icon(Icons.share, color: Colors.pink[400], size: 30),
                const SizedBox(height: 5),
                Text(
                  'PARTAGE',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink[400],
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 6. Widget pour la partie rubriques (images côte à côte)
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Première image (Presse)
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.asset(
              'assets/images/design.jpg',
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          // Deuxième image (Mode)
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.asset(
              'assets/images/presse.jpg',
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}